%% Resume.cls
%% Originally by Philip Stone (2021), substantially revised.
%%
%% This work may be distributed and/or modified under the
%% conditions of the LaTeX Project Public License, either version 1.3
%% or (at your option) any later version.
%% http://www.latex-project.org/lppl.txt
\NeedsTeXFormat{LaTeX2e}
\def\ClassDate{2024/01/01}
\def\ClassVersion{4.0}
\ProvidesClass{Resume}[\ClassDate Resume \ClassVersion]
\DeclareOption{twocolumn}{\OptionNotUsed}
\DeclareOption{twoside}{\OptionNotUsed}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{memoir}}
\ExecuteOptions{a4paper}
\ProcessOptions\relax
\LoadClass[8pt, onecolumn, oneside]{memoir}
% ── Page geometry ────────────────────────────────────────────────────────────
\setlrmarginsandblock{0.8cm}{0.8cm}{*}
\setulmarginsandblock{1.0cm}{*}{*}
\setheadfoot{8pt}{10pt}
\checkandfixthelayout
% ── Core packages ────────────────────────────────────────────────────────────
\RequirePackage{hyperref}
\RequirePackage[nodayofweek]{datetime}
\RequirePackage{multicol}
\RequirePackage{marvosym}
\RequirePackage{graphicx}
\RequirePackage[x11names]{xcolor}
\RequirePackage{roboto}
\RequirePackage[T1]{fontenc}
\RequirePackage{etoolbox}
\RequirePackage{xstring}
% ── New packages (improvements) ──────────────────────────────────────────────
%  microtype:  reduces underfull/overfull hbox warnings automatically
\RequirePackage[final, tracking=true, kerning=true, spacing=true]{microtype}
%  ragged2e:   provides \RaggedRight, which avoids bad spacing in narrow cols
\RequirePackage{ragged2e}
%  paracol:    proper multi-column layout (replaces minipage for page columns)
\RequirePackage{paracol}
%  xparse:     robust command definitions with optional arguments
\RequirePackage{xparse}
%  enumitem:   fine-grained list control
\RequirePackage{enumitem}
\setlist{nosep}
% ── Page style ───────────────────────────────────────────────────────────────
\pagestyle{empty}
\addtolength{\parskip}{1pt}
% ── Section alignment ────────────────────────────────────────────────────────
\def\SectionAlignment{flushleft}
\newcommand{\setSectionAlignment}[1]{%
    \IfEqCase{#1}{%
        {left}{\def\SectionAlignment{flushleft}}%
        {right}{\def\SectionAlignment{flushright}}%
    }%
}
% ── Heading colour ───────────────────────────────────────────────────────────
\def\HeadingColour{SlateGray3}
\newcommand{\setHeadingColours}[1]{\def\HeadingColour{#1}}
% ── Page colour ──────────────────────────────────────────────────────────────
\def\PageColour{white}
\newcommand{\setPageColour}[1]{%
    \def\PageColour{#1}%
    \pagecolor{\PageColour}%
}
% ── Header alignment ─────────────────────────────────────────────────────────
\def\HeaderAlignment{flushright}
\newcommand{\setHeaderAlignment}[1]{%
    \IfEqCase{#1}{%
        {left}{\def\HeaderAlignment{flushleft}}%
        {right}{\def\HeaderAlignment{flushright}}%
    }%
}
% ── Contact location (below name or opposite) ────────────────────────────────
\def\contactloc{below}
\newcommand{\setContactLocation}[1]{%
    \IfEqCase{#1}{%
        {below}{\def\contactloc{below}}%
        {opposite}{\def\contactloc{opposite}}%
    }%
}
% ── Personal details storage ─────────────────────────────────────────────────
\def\rcvname{}
\def\rcvjobtitle{}
\def\rcvmobileno{}
\def\rcvhomeno{}
\def\rcvemailaddr{}
\def\rcvwebaddr{}
\def\rcvimageloc{}
\newcommand{\setYourName}[1]{\def\rcvname{#1}}
\newcommand{\setYourJobTitle}[1]{\def\rcvjobtitle{#1}}
\newcommand{\setYourMobileNo}[1]{\def\rcvmobileno{#1}}
\newcommand{\setYourHomeNo}[1]{\def\rcvhomeno{#1}}
\newcommand{\setYourEmailAddr}[1]{\def\rcvemailaddr{#1}}
\newcommand{\setYourWebAddr}[1]{\def\rcvwebaddr{#1}}
% ── Header variants ──────────────────────────────────────────────────────────
% Internal helper: renders contact lines
\newcommand{\rcvcontactlines}{%
    \ifdefempty{\rcvmobileno}{}{%
        \robotoThin{\normalsize{%
            \textcolor{\HeadingColour}{\Mobilefone}\ \rcvmobileno\\%
        }}%
    }%
    \ifdefempty{\rcvhomeno}{}{%
        \robotoThin{\normalsize{%
            \textcolor{\HeadingColour}{\Telefon}\ \rcvhomeno\\%
        }}%
    }%
    \ifdefempty{\rcvemailaddr}{}{%
        \robotoThin{\normalsize{%
            \textcolor{\HeadingColour}{\Letter}\ \rcvemailaddr\\%
        }}%
    }%
    \ifdefempty{\rcvwebaddr}{}{%
        \robotoThin{\normalsize{%
            \textcolor{\HeadingColour}{\Mundus}\ \rcvwebaddr\\%
        }}%
    }%
}
% Internal helper: renders name + job title
\newcommand{\rcvnamelines}{%
    \textcolor{\HeadingColour}{\robotoThin{\textbf{\Huge{\rcvname}}}}\\%
    \robotoThin{\LARGE{\rcvjobtitle}}\\%
}
% All contact below name
\newcommand{\HeaderText}{%
    \noindent\begin{minipage}{1.0\linewidth}%
        \begin{\HeaderAlignment}%
            \rcvnamelines%
            \rcvcontactlines%
        \end{\HeaderAlignment}%
    \end{minipage}%
}
% Name left, contact right
\newcommand{\HeaderRightContact}{%
    \noindent\begin{minipage}{0.5\linewidth}%
        \begin{flushleft}%
            \rcvnamelines%
        \end{flushleft}%
    \end{minipage}%
    \begin{minipage}{0.5\linewidth}%
        \begin{flushright}%
            \rcvcontactlines%
        \end{flushright}%
    \end{minipage}%
}
% Name right, contact left
\newcommand{\HeaderLeftContact}{%
    \noindent\begin{minipage}{0.5\linewidth}%
        \begin{flushleft}%
            \rcvcontactlines%
        \end{flushleft}%
    \end{minipage}%
    \begin{minipage}{0.5\linewidth}%
        \begin{flushright}%
            \rcvnamelines%
        \end{flushright}%
    \end{minipage}%
}
\newcommand{\HeaderTextOppo}{%
    \IfEqCase{\HeaderAlignment}{%
        {flushleft}{\HeaderRightContact}%
        {flushright}{\HeaderLeftContact}%
    }%
}
% Image variants
\newcommand{\HeaderRightImage}{%
    \noindent\begin{minipage}{0.5\linewidth}%
        \begin{flushleft}%
            \rcvnamelines%
            \smallskip%
            \rcvcontactlines%
        \end{flushleft}%
    \end{minipage}%
    \begin{minipage}{0.5\linewidth}%
        \begin{flushright}%
            \includegraphics[width=2.5cm,height=2.5cm,keepaspectratio]{\rcvimageloc}%
        \end{flushright}%
    \end{minipage}%
}
\newcommand{\HeaderLeftImage}{%
    \noindent\begin{minipage}{0.5\linewidth}%
        \begin{flushleft}%
            \includegraphics[width=2.5cm,height=2.5cm,keepaspectratio]{\rcvimageloc}%
        \end{flushleft}%
    \end{minipage}%
    \begin{minipage}{0.5\linewidth}%
        \begin{flushright}%
            \rcvnamelines%
            \smallskip%
            \rcvcontactlines%
        \end{flushright}%
    \end{minipage}%
}
% Image toggle
\newtoggle{useImage}
\newcommand{\setImage}[1]{%
    \IfEq{#1}{}{%
        \togglefalse{useImage}%
        \def\rcvimageloc{}%
    }{%
        \toggletrue{useImage}%
        \def\rcvimageloc{#1}%
    }%
}
% ── Show header ──────────────────────────────────────────────────────────────
\newcommand{\showHeader}{%
    \hypersetup{%
        pdftitle   = {CV for \rcvname},%
        pdfauthor  = {\rcvname},%
        pdfsubject = {CV for \rcvname},%
        pdfkeywords = {CV, resume, \rcvname, \rcvjobtitle},%
        pdfproducer = {Resume \ClassVersion\ class}%
    }%
    \iftoggle{useImage}{%
        \IfEqCase{\HeaderAlignment}{%
            {flushleft}{\HeaderRightImage}%
            {flushright}{\HeaderLeftImage}%
        }%
    }{%
        \IfEqCase{\contactloc}{%
            {below}{\HeaderText}%
            {opposite}{\HeaderTextOppo}%
        }%
    }%
}
% ── Personal statement ───────────────────────────────────────────────────────
\newcommand{\personalStatement}[1]{%
    \begin{\SectionAlignment}%
        \textcolor{black}{\robotoThin{#1}}%
    \end{\SectionAlignment}%
}
% ── Section heading ──────────────────────────────────────────────────────────
\newcommand{\compactHeading}[1]{%
    \vspace{0.8em}%
    \noindent\textcolor{\HeadingColour}{\robotoThin{\textbf{\large{#1}}}}%
    \par\vspace{0.1em}%
    \hrule%
    \vspace{0.5em}%
}
% Alias for compactHeading (descriptive name)
\let\sectionHeading\compactHeading
% ── Education entry ──────────────────────────────────────────────────────────
% Usage: \educationEntry{year}{Degree Title}{Institution}
\newcommand{\educationEntry}[3]{%
    \noindent\textbf{#2}\\%
    \textit{#3}\\%
    #1%
    \par\vspace{0.5em}%
}
% Backward-compatible alias
\let\compactEducation\educationEntry
% ── Role header ──────────────────────────────────────────────────────────────
% Usage: \roleStart{dates}{Job Title}{Company}
%        \roleStart{dates}{Job Title}{Company}[Optional summary sentence.]
%
% The optional fourth argument (#4) adds a brief summary line below the header.
% If omitted, no summary line is printed and no empty space is left.
\NewDocumentCommand{\roleStart}{ m m m o }{%
    \par\vspace{0.4em}%
    \noindent\textbf{#2}\hfill{\small\textit{#1}}\\%
    \textit{#3}%
    \IfValueT{#4}{%
        \par\vspace{0.15em}%
        \rmfamily #4%
    }%
    \par\vspace{0.1em}%
}
% ── Role details environment ─────────────────────────────────────────────────
% Use \begin{roledetails} ... \item ... \end{roledetails}
% instead of \compactAchievements{...}{...}{...}{...}
% Unbounded number of bullets, no empty braces needed.
\newenvironment{roledetails}{%
    \vspace{-0.2em}%
    \begin{itemize}[%
        leftmargin=*,%
        itemsep=1pt,%
        topsep=2pt,%
        parsep=0pt%
    ]%
}{%
    \end{itemize}%
    \vspace{0.2em}%
}
% Alias so existing documents using \begin{achievements} still work
\let\achievements\roledetails
\let\endachievements\endroledetails
% ── Skills list helper (optional utility) ────────────────────────────────────
% Usage: \skillset{Category}{item1, item2, item3}
\newcommand{\skillset}[2]{%
    \noindent\textbf{#1}\\%
    #2%
    \par\vspace{0.4em}%
}
% ── Letter support (retained for completeness) ───────────────────────────────
\def\recpname{}
\def\recpjobtitle{}
\def\recproad{}
\def\recptown{}
\def\recpcity{}
\def\recppostcode{}
\newcommand{\setRecpName}[1]{\def\recpname{#1}}
\newcommand{\setRecpJobTitle}[1]{\def\recpjobtitle{#1}}
\newcommand{\setRecpRoad}[1]{\def\recproad{#1}}
\newcommand{\setRecpTown}[1]{\def\recptown{#1}}
\newcommand{\setRecpCity}[1]{\def\recpcity{#1}}
\newcommand{\setRecpPostcode}[1]{\def\recppostcode{#1}}
\newcommand{\makeLetter}{%
    \setlength{\parindent}{0em}%
    \begin{flushright}\today\end{flushright}%
    \noindent\recpname\\%
    \ifdefempty{\recpjobtitle}{}{\recpjobtitle\\}%
    \recproad\\ \recptown\\ \recpcity\\ \recppostcode%
}
\newcommand{\closeletter}[1]{%
    \includegraphics{#1}\\\bigskip\rcvname%
}
