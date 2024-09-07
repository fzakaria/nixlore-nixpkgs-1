From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] motoc: init at 0.2.0
Date: Sat, 07 Sep 2024 00:12:00 +0000
Message-ID: <340172.rc1747830372@nixpkgs.nixlore.dev>
In-Reply-To: <340172.rc1747815015@nixpkgs.nixlore.dev>
References: <340172@nixpkgs.nixlore.dev> <340172.rc1747815015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340172#discussion_r1747830372
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/motoc/package.nix b/pkgs/by-name/mo/motoc/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "motoc";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "galister";
> +    repo = "motoc";
> +    rev = "refs/tags/v${version}";

I prefer to be explicit, to the point of nitting on other PRs to add the `refs/tags/` prefix.
