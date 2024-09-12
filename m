From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gen-license: 0.1.2 -> 0.1.4
Date: Thu, 12 Sep 2024 18:38:58 +0000
Message-ID: <321190.rc1757386833@nixpkgs.nixlore.dev>
In-Reply-To: <321190.patch.5877cd8c9f47@nixpkgs.nixlore.dev>
References: <321190@nixpkgs.nixlore.dev> <321190.patch.5877cd8c9f47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321190#discussion_r1757386833
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gen-license/package.nix b/pkgs/by-name/ge/gen-license/package.nix
> @@ -1,22 +1,26 @@
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "gen-license";
> -  version = "0.1.2";
> +  version = "0.1.4";
>  
> -  src = fetchCrate {
> -    inherit pname version;
> -    hash = "sha256-YZcycLQ436cjr2YTT7TEyMdeLTOl9oEfa5x3lgnnYyo=";

why switch to fetchFromGitHub?
