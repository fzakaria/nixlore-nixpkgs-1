From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: bootstrap from CLISP on supported systems
Date: Wed, 25 Oct 2023 06:19:20 +0000
Message-ID: <263065.rc1371210773@nixpkgs.nixlore.dev>
In-Reply-To: <263065.rc1369615327@nixpkgs.nixlore.dev>
References: <263065@nixpkgs.nixlore.dev> <263065.rc1369615327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263065#discussion_r1371210773
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/bootstrap.nix b/pkgs/development/compilers/sbcl/bootstrap.nix
> @@ -2,31 +2,13 @@
> [...]
>      };
> -    aarch64-linux = {
> -      version = "1.3.16";
> -      system = "arm64-linux";
> -      sha256 = "0q1brz9c49xgdljzfx8rpxxnlwhadxkcy5kg0mcd9wnxygind1cl";
> -    };
>      armv7l-linux = {
>        version = "1.2.14";

At least for FreeBSD, Nixpkgs support for the platform previously existed but is currently broken.  There are some attempts to restore this support and get it right this time. I expect CLISP to work there fine once we have general platform support.
