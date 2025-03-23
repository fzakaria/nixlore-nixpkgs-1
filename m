From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2024-20241027 -> 2024-final
Date: Sun, 23 Mar 2025 17:40:14 +0000
Message-ID: <390498.c2746333057@nixpkgs.nixlore.dev>
In-Reply-To: <390498@nixpkgs.nixlore.dev>
References: <390498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390498#issuecomment-2746333057
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Asymptote doesn't build on Linux:
```
error: builder for '/nix/store/v71hwjzbhvryz2j3v6algy5b9mfsdja1-asymptote-3.01.drv' failed with exit code 1;
       last 25 log lines:
       > checking for vfork.h... no
       > checking for fork... yes
       > checking for vfork... yes
       > checking for working fork... yes
       > checking for working vfork... (cached) yes
       > checking for dup2... yes
       > checking for floor... yes
       > checking for memset... yes
       > checking for strchr... yes
       > checking for tgamma... yes
       > checking for lgamma... yes
       > checking for memrchr... yes
       > checking for popcount... no
       > checking for strftime... yes
       > checking for error_at_line... yes
       > checking for declarations of fseeko and ftello... yes
       > checking for strptime... yes
       > checking for strnlen... yes
       > configure: creating ./config.status
       > config.status: creating Makefile
       > config.status: creating doc/Makefile
       > config.status: creating doc/png/Makefile
       > config.status: creating config.h
       > configure: WARNING: unrecognized options: --disable-dependency-tracking
       > substituteStream() in derivation asymptote-3.01: ERROR: pattern glew.o\ -lGLX doesn't match anything in file 'Makefile'
       For full logs, run 'nix log /nix/store/v71hwjzbhvryz2j3v6algy5b9mfsdja1-asymptote-3.01.drv'.
```
