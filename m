From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kchmviewer: enable on unix
Date: Thu, 05 Jun 2025 17:27:09 +0000
Message-ID: <410878.rc2129471552@nixpkgs.nixlore.dev>
In-Reply-To: <410878.rc2129448468@nixpkgs.nixlore.dev>
References: <410878@nixpkgs.nixlore.dev> <410878.rc2129448468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410878#discussion_r2129471552
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kchmviewer/default.nix b/pkgs/applications/misc/kchmviewer/default.nix
> @@ -36,6 +36,15 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/gyunaev/kchmviewer/pull/35/commits/b68ed6fe72eaf9ee4e7e42925f5071fbd02dc6b3.patch";
> +      hash = "sha256-sJA0RE0Z83tYv0S42yQYWKKeLhW+YDsrxLkY5aMKKT4=";
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/gyunaev/kchmviewer/pull/35/commits/d307e4e829c5a6f57ab0040f786c3da7fd2f0a99.patch";
> +      hash = "sha256-FWYfqG8heL6AnhevueCWHQc+c6Yj4+DuIdjIwXVZ+O4=";
> +    })

> I can't seem to locate the PRs these came from, please link them

https://github.com/gyunaev/kchmviewer/pull/35
