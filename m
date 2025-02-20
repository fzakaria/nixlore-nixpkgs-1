From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xremap: init at 0.10.10
Date: Thu, 20 Feb 2025 04:44:18 +0000
Message-ID: <383512.rc1962850830@nixpkgs.nixlore.dev>
In-Reply-To: <383512.patch.58f9393f9809@nixpkgs.nixlore.dev>
References: <383512@nixpkgs.nixlore.dev> <383512.patch.58f9393f9809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383512#discussion_r1962850830
X-GitHub-Login: linuxmobile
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

You need to remove `refs/tags/` to compile without errors!
