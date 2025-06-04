From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfaketime: ignore a failing test on aarch64-darwin for now
Date: Wed, 04 Jun 2025 16:05:08 +0000
Message-ID: <413916.c2940593878@nixpkgs.nixlore.dev>
In-Reply-To: <413916@nixpkgs.nixlore.dev>
References: <413916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413916#issuecomment-2940593878
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum, ok, this break texlive on aarch64-darwin:
```
texlive> fmtutil: running `faketime -f '@1980-01-01 00:00:00 x0.001' luatex -ini   -jobname=dvilualatex -progname=dvilualatex dvilualatex.ini' ...
texlive> fmtutil [ERROR]: running `faketime -f '@1980-01-01 00:00:00 x0.001' luahbtex -ini   -jobname=luahbtex -progname=luahbtex luatex.ini </dev/null' return status: 137
texlive> fmtutil [ERROR]: returning error due to option --strict
```
