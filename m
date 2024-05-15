From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cdemu: updates, fixes and build simplification
Date: Wed, 15 May 2024 08:17:50 +0000
Message-ID: <311780.rc1601170580@nixpkgs.nixlore.dev>
In-Reply-To: <311780.rc1601106653@nixpkgs.nixlore.dev>
References: <311780@nixpkgs.nixlore.dev> <311780.rc1601106653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311780#discussion_r1601170580
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/cdemu/base.nix b/pkgs/applications/emulators/cdemu/base.nix
> @@ -1,12 +1,16 @@
> -{ pname, version, pkgSha256 }:

Judging by the state of the issue you linked, the proliferation of non - auto-wired default-parameters throughout nixpkgs, and the lack of established alternatives, I'd still judge this to be the intended use of callPackage, despite being dangerous and even if only by sufferance.

Curious though, how in this light, the previous solution with two lambdas was actually "more correct" ...
