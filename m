From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv improper escaped -rpath in NIX_LDFLAGS causes linking failure in flake devShell
Date: Sat, 06 Jul 2024 06:33:51 +0000
Message-ID: <324108.c2211680482@nixpkgs.nixlore.dev>
In-Reply-To: <324108@nixpkgs.nixlore.dev>
References: <324108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324108#issuecomment-2211680482
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/177952 looks related? Tl;DR: spaces in paths are hard to handle on UNIX without breaking separator assumptions.
