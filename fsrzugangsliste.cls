% Copyright (C) 2026 Fachschaftsrat Physik der Universität des Saarlandes
%
% This work may be distributed and/or modified under the
% conditions of the LaTeX Project Public License, either version 1.3c
% of this license or (at your option) any later version.
% The latest version of this license is in
%   https://www.latex-project.org/lppl.txt
% and version 1.3c or later is part of all distributions of LaTeX
% version 2008 or later.
%
% This work has the LPPL maintenance status `maintained'.
% The Current Maintainer of this work is Jannik Zenker.
%
% This work consists of the files fsrbase.sty and fsrprotocol.cls.
% The logo media/fsr-logo.png is NOT part of this work and is not
% covered by the LPPL (see README.md).
%
% --- Dokumentenklasse für die jährliche Liste der Zugangsberechtigten --- %
% Mit dieser Klasse wird einmal im Jahr die Liste der Personen erstellt, die mit
% ihrer Karte Zugang zu Gebäude E2.6 / Büro E.01 erhalten sollen.
% Basis ist die Dokumentklasse "scrartcl". Die Einstellungen in der Reihenfolge:
% fontsize: Schriftgröße
% paper: Papierformat
% pagesize: Papierformat im PDF ("auto" überträgt das Papierformat aus der Option "paper" auf diese Option).
% parskip: Setzt bei neuen Absätzen einen etwas größeren Abstand zum vorherigen Abschnitt, statt die Zeile einzurücken (ähnlich zu Microsoft Word),
% DIV: Steuert die sogenannte "Satzspiegelberechnung". Diese kontrolliert, wie groß das Verhältnis zwischen Randbereich und Textbereich ist.
%
% Benutzung (Beispiel):
%   \documentclass{fsrzugangsliste}
%   \newcommand{\Gueltigab}{01.04.2027}
%   \newcommand{\Stand}{14.12.2026}
%   \begin{document}
%   \begin{Zugangsliste}{Mitglieder}
%     \Person{Max Mustermann}{87654321}{Finanzen}
%     \Person{Lisa Beispiel}{01234567}{}
%   \end{Zugangsliste}
%   \begin{Zugangsliste}{Ältestenrat}
%     \Person{Erika Mustermann}{12345678}{Mitglied}
%   \end{Zugangsliste}
%   \end{document}
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{fsrzugangsliste}
\LoadClass[fontsize=11pt, parskip=half, DIV=12]{scrartcl}
\KOMAoptions{paper=a4, pagesize=auto}
\renewcommand{\familydefault}{\sfdefault} % Sans-Serif Schriftart laden (wie in der Calc-Vorlage)
\PassOptionsToPackage{table}{xcolor} % Option "table" für abwechselnd gefärbte Tabellenzeilen (muss vor fsrbase stehen)
\RequirePackage{fsrbase} % Paket, welches default optionen für alle Dokumente des FSR enthält (z.B. Farben, Standard-Pakete oder ein Befehl fürs Logo)

\RequirePackage{longtable} % Tabellen, die über mehrere Seiten umbrechen dürfen
\RequirePackage{array} % Erweiterte Spaltendefinitionen
\RequirePackage{scrlayer-scrpage} % Fußzeile mit Stand und Seitenzahl

% --- Farben --- %
% Alle Farben kommen aus fsrbase (fsrprimarycolor, fsrsecondarycolor, fsrgrey).
\colorlet{zugangline}{fsrgrey!25} % Tabellenlinien
\colorlet{zuganglight}{fsrgrey!8} % jede zweite Zeile

% --- Fußzeile --- %
\clearpairofpagestyles
\setkomafont{pagefoot}{\normalfont}
\ofoot{\small\color{fsrgrey}Seite \thepage}
\ifoot{\small\color{fsrgrey}Liste der Zugangsberechtigten ab \Gueltigab{} · Stand: \Stand}
\pagestyle{scrheadings}

% --- Befehle --- %

% Prüft, ob ein Makro vor \begin{document} definiert wurde
\newcommand{\Checkrequiredmacro}[1]{%
	\@ifundefined{#1}{%
		\ClassError{fsrzugangsliste}{Makro \expandafter\string\csname#1\endcsname\space ist nicht definiert}{Bitte definiere \expandafter\string\csname#1\endcsname\space vor \string\begin{document}.}%
}{}%
}

% Kopf: Titel, Gebäude und Gültigkeitsbeginn links, Logo rechts
\newcommand{\Printheader}{%
	\noindent
	\begin{minipage}[b]{0.7\linewidth}
		{\fontsize{20pt}{24pt}\selectfont\bfseries\color{fsrprimarycolor}Liste der Zugangsberechtigten\par}
		\vspace{0.4em}
		{\large\color{fsrgrey}Gebäude E2.6 · Büro E.01\par}
		{\large\color{fsrgrey}Fachschaftsrat Physik\par}
		\vspace{0.4em}
		\textbf{Gültig ab:} \Gueltigab
	\end{minipage}%
	\hfill
	\begin{minipage}[b]{0.28\linewidth}
		\raggedleft
		\fsrlogo[3cm]
	\end{minipage}%
	\par\vspace{1em}
	{\color{zugangline}\hrule height 0.75pt}
	\vspace{0.5em}
}

% Zählt alle Einträge der Liste
\newcounter{zuganggesamt}

% Eine Person der Liste
% 1. Argument: Name
% 2. Argument: Kartennummer (wird als Text gesetzt, führende Nullen bleiben erhalten)
% 3. Argument: Rolle (darf leer bleiben)
\newcommand{\Person}[3]{%
	\stepcounter{zuganggesamt}%
	#1 & \texttt{#2} & #3 \\
}

% Umgebung für einen Abschnitt der Liste (z.B. Ältestenrat, Mitglieder)
% 1. Argument: Überschrift des Abschnitts
% Innerhalb der Umgebung wird für jede Person \Person{Name}{Kartennummer}{Rolle} verwendet.
\newenvironment{Zugangsliste}[1]{%
	\par\vspace{1em}%
	\arrayrulecolor{zugangline}%
	\setlength{\arrayrulewidth}{0.6pt}%
	\renewcommand{\arraystretch}{1.5}%
	\setlength{\LTpre}{0pt}\setlength{\LTpost}{0pt}%
	\rowcolors{3}{white}{zuganglight}%
	\begin{longtable}{|p{0.42\linewidth}|p{0.22\linewidth}|>{\raggedright\arraybackslash}p{0.26\linewidth}|}
		\hline
		\multicolumn{3}{|l|}{\cellcolor{fsrprimarycolor}\color{white}\bfseries\large #1}                                   \\
		\rowcolor{fsrsecondarycolor}
		\textcolor{white}{\bfseries Name} & \textcolor{white}{\bfseries Kartennummer} & \textcolor{white}{\bfseries Rolle} \\
		\hline
		\endfirsthead
		\hline
		\multicolumn{3}{|l|}{\cellcolor{fsrprimarycolor}\color{white}\bfseries\large #1 (Fortsetzung)}                     \\
		\rowcolor{fsrsecondarycolor}
		\textcolor{white}{\bfseries Name} & \textcolor{white}{\bfseries Kartennummer} & \textcolor{white}{\bfseries Rolle} \\
		\hline
		\endhead
		\hline
		\endfoot
		}{%
	\end{longtable}%
}

% Abschluss: Gesamtzahl der Einträge
\newcommand{\Printsummary}{%
	\par\vspace{1.5em}
	\textbf{Zugangsberechtigte insgesamt:} \thezuganggesamt
}

% --- Fester Dokumentinhalt --- %
\AtBeginDocument{%
	\Checkrequiredmacro{Gueltigab}
	\Checkrequiredmacro{Stand}
	\Printheader
}
\AtEndDocument{%
	\Printsummary
}
