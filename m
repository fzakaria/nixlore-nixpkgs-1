From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xremap: init at 0.10.10
Date: Thu, 20 Feb 2025 10:21:50 +0000
Message-ID: <383512.rc1963285975@nixpkgs.nixlore.dev>
In-Reply-To: <383512.rc1962850830@nixpkgs.nixlore.dev>
References: <383512@nixpkgs.nixlore.dev> <383512.rc1962850830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383512#discussion_r1963285975
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xremap/package.nix b/pkgs/by-name/xr/xremap/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "xremap";
> +  version = "0.10.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "k0kubun";
> +    repo = "xremap";
> +    tag = "refs/tags/v${version}";

It does compile without errors though. 

I have chosen `refs/tags` based on this review:
https://github.com/NixOS/nixpkgs/pull/283278#discussion_r1842554523
And this PR:
https://github.com/NixOS/nixpkgs/pull/352641

Still want me to remove?
