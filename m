From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-branchless: fix tests with Git > 2.44.0
Date: Sun, 24 Mar 2024 06:57:10 +0000
Message-ID: <298309.rc1536752213@nixpkgs.nixlore.dev>
In-Reply-To: <298309.rc1536692918@nixpkgs.nixlore.dev>
References: <298309@nixpkgs.nixlore.dev> <298309.rc1536692918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298309#discussion_r1536752213
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-branchless/default.nix b/pkgs/applications/version-management/git-branchless/default.nix
> @@ -23,6 +24,18 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> +  patches = [
> +    # Fix tests with Git 2.44.0+
> +    (fetchpatch {
> +      url = "https://github.com/arxanas/git-branchless/pull/1245.patch";
> +      hash = "sha256-gBm0A478Uhg9IQVLQppvIeTa8s1yHUMddxiUbpHUvGw=";
> +    })
> +    (fetchpatch {

Done!
