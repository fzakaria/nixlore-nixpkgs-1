From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tenv: init 1.2.0
Date: Fri, 22 Mar 2024 10:32:18 +0000
Message-ID: <297642.rc1535374021@nixpkgs.nixlore.dev>
In-Reply-To: <297642.rc1535372705@nixpkgs.nixlore.dev>
References: <297642@nixpkgs.nixlore.dev> <297642.rc1535372705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297642#discussion_r1535374021
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tenv/package.nix b/pkgs/by-name/te/tenv/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +buildGoModule rec {
> +  pname = "tenv";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "tofuutils";
> +    repo = "tenv";
> +    rev = version;

Please, *always* re-build before pushing changes. Package was broken.
Also run `nixpkgs-review` tool to verify downstream breakage. (For whatever you are doing.)
I get that this package is new. And there isn't downstream. But make it a habit still.
