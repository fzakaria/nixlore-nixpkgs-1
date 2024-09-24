From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: "Official" Compilers Team
Date: Tue, 24 Sep 2024 05:19:57 +0000
Message-ID: <344078.c2370193425@nixpkgs.nixlore.dev>
In-Reply-To: <344078@nixpkgs.nixlore.dev>
References: <344078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344078#issuecomment-2370193425
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Given that some of the things slowly move to `pkgs/by-name`, maybe defining in terms of `pkgs/development/compilers` will not stand the test of time.

2. Uniformising between any two of SBCL, Julia, FPC, OCaml, FASM, TypeScript (these are all currently in the compilers directory) with their very different considerations and contexts looks to me like way more trouble than it is worth.
