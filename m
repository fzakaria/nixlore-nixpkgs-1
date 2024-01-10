From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] archivebox: 0.6.2 -> 0.7.2
Date: Wed, 10 Jan 2024 08:49:35 +0000
Message-ID: <277647.rc1447058413@nixpkgs.nixlore.dev>
In-Reply-To: <277647.patch.0b375dbe8d55@nixpkgs.nixlore.dev>
References: <277647@nixpkgs.nixlore.dev> <277647.patch.0b375dbe8d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277647#discussion_r1447058413
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readability-extractor/package.nix b/pkgs/by-name/re/readability-extractor/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "readability-extractor";
> +  version = "0.0.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "ArchiveBox";
> +    repo = pname;
> +    rev = "be5c3222990d4f0459b21e74802565309bdd1d52";

Can we open an upstream issue asking for tags?
