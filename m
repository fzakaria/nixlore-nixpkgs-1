From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isabelle: 2024 -> 2025
Date: Wed, 28 May 2025 17:30:26 +0000
Message-ID: <389562.rc2112416593@nixpkgs.nixlore.dev>
In-Reply-To: <389562.rc2112338674@nixpkgs.nixlore.dev>
References: <389562@nixpkgs.nixlore.dev> <389562.rc2112338674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389562#discussion_r2112416593
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18364,19 +18364,13 @@ with pkgs;
>    isabelle = callPackage ../by-name/is/isabelle/package.nix {
>      polyml = polyml.overrideAttrs {
>        pname = "polyml-for-isabelle";
> -      version = "2024";
> +      version = "2025";

Yeah, no problem
