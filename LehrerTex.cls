% mathsheet.cls
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{LehrerTex}[2025/10/24 v0.1 Klasse für Mathe-Arbeitsblätter und Klausuren]

% --------------------------------------------------------------------
% 1. Optionen definieren
% --------------------------------------------------------------------
\DeclareOption{übungsblatt}{\def\mathsheet@type{ubungsblatt}}
\DeclareOption{klausur}{\def\mathsheet@type{klausur}}
\ExecuteOptions{arbeitsblatt}
\ProcessOptions\relax

% --------------------------------------------------------------------
% 2. Basis-Klasse laden
% --------------------------------------------------------------------
\LoadClass[a4paper,12pt]{article}  % oder scrartcl (KOMA-Script)

% --------------------------------------------------------------------
% 3. Pakete laden
% --------------------------------------------------------------------
\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage{lmodern}
\RequirePackage{geometry}
\RequirePackage{xparse}
\RequirePackage{tcolorbox}
\RequirePackage{tikz}
\RequirePackage{xstring}
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{tokcycle}
\RequirePackage{environ}

\geometry{margin=2.5cm}

% --------------------------------------------------------------------
% 4. Zähler & Layout-Einstellungen
% --------------------------------------------------------------------
\newcounter{aufgabe}
\newcounter{teilaufgabe}[aufgabe]
\newcounter{gesamtpunkte}
\setcounter{gesamtpunkte}{0}

\renewcommand{\theaufgabe}{\arabic{aufgabe}}
\renewcommand{\theteilaufgabe}{\alph{teilaufgabe})}
\renewcommand{\thegesamtpunkte}{\arabic{gesamtpunkte}}


%---------------------------------------
%Logik für die Punkteanzeige
%---------------------------------------


% --------------------------------------------------------------------
% 5. Befehle & Umgebungen
% --------------------------------------------------------------------
\NewDocumentCommand{\aufgabe}{O{} O{0} m}{%
  \addtocounter{gesamtpunkte}{#2}%
  \setcounter{teilaufgabe}{0}%
  \refstepcounter{aufgabe}%
  \par\medskip
  \noindent\textbf{Aufgabe~\theaufgabe.}~#3%
  \IfStrEq{\mathsheet@type}{klausur}{\hfill (#2 Punkte)\par}{}
  \IfNoValueF{#1}{%
    \vspace{#1}%
  }%
  \par
}

\NewDocumentCommand{\teilaufgabe}{O{} o m}{%
  \refstepcounter{teilaufgabe}%
  \par\smallskip
  \noindent\textbf{\theteilaufgabe}~#3%
  \IfNoValueF{#2}{%
         (#2 Punkte)%
  }%
  \IfNoValueF{#1}{%
    \vspace{#1}%
  }%
  \par
}

% --------------------------------------------------------------------
% 6. Titelgestaltung (je nach Typ)
% --------------------------------------------------------------------
\NewDocumentCommand{\mathsheettitle}{O{} O{} O{}}{%
  % Wenn Klausurmodus aktiv ist:
  \IfStrEq{\mathsheet@type}{klausur}{%
    % Kopfzeile mit Name, Punktzahl, Note
    \noindent
    \begin{minipage}[t]{0.5\textwidth}
      \textbf{Name:}\rule{6cm}{0.4pt}
    \end{minipage}%
    \hfill
    \begin{minipage}[t]{0.4\textwidth}
      \raggedleft
      \textbf{Punkte:}\rule{1.5cm}{0.4pt}/\thegesamtpunkte\\[0.5em]
      \textbf{Note:}\rule{1.5cm}{0.4pt}
    \end{minipage}
    \vspace{1cm}
  }{}

  % Haupttitel
  \begin{center}
    {\LARGE\bfseries
      \IfStrEq{\mathsheet@type}{ubungsblatt}{Übungsblatt}{%
      \IfStrEq{\mathsheet@type}{klausur}{Klausur aus der Mathematik}{}}%
    }\\[1em]
    \IfNoValueF{#1}{{\large #1}\\[0.5em]}
    \IfNoValueF{#2}{{\large #2}\\[0.5em]}
    \IfNoValueF{#3}{{\large #3}\\[0.5em]}

  \end{center}
  \vspace{1cm}
}

% --------------------------------------------------------------------
% 7. Ende der Datei
% --------------------------------------------------------------------
\endinput
