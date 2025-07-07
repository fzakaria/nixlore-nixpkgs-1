From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocdbgapi
Date: Mon, 07 Jul 2025 06:00:03 +0000
Message-ID: <421822.c3043572924@nixpkgs.nixlore.dev>
In-Reply-To: <421822@nixpkgs.nixlore.dev>
References: <421822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421822#issuecomment-3043572924
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chrjabs I haven't tried reverting the TexLive update yet, but #422381 doesn't fix the build. `nix build .#rocmPackages.rocdbgapi` still gives me the same error:
```
Chapter 2.
(./group__symbol__versions__group.tex
[9]
[10]) (./group__basic__group.tex
[11]
[12]
[13]
! Undefined control sequence.
<argument> ...rtpbox {\@nextchar }\insert@pcolumn
                                                  \@endpbox \do@row@strut \o...
l.146 \begin{DoxyEnumFields}[2]{Enumerator}

?
! Emergency stop.
<argument> ...rtpbox {\@nextchar }\insert@pcolumn
                                                  \@endpbox \do@row@strut \o...
l.146 \begin{DoxyEnumFields}[2]{Enumerator}

!  ==> Fatal error occurred, no output PDF file produced!
```
