From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbsd.{sys,stand}: Pin clang18 & make useful running out of a nix store
Date: Fri, 04 Sep 2026 08:14:18 +0000
Message-ID: <371695.c5537687034@nixpkgs.nixlore.dev>
In-Reply-To: <371695@nixpkgs.nixlore.dev>
References: <371695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371695#issuecomment-5537687034
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i'd try to do it myself but i don't have an openbsd machine to work with :)

You don't need one! Nix can't build things on openbsd anyway. You want to build `pkgsCross.x86_64-openbsd.openbsd.sys` :D (probably only works from x86_64-linux)
