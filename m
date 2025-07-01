From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Tue, 01 Jul 2025 00:08:53 +0000
Message-ID: <412029.rc2176168500@nixpkgs.nixlore.dev>
In-Reply-To: <412029.r2973110072@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev> <412029.r2973110072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#discussion_r2176168500
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json2kdl/package.nix b/pkgs/by-name/js/json2kdl/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "json2kdl";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "AgathaSorceress";
> +    repo = "json2kdl";
> +    rev = "v${finalAttrs.version}";

nit, but since I'm already requesting changes...
```suggestion
    tag = "v${finalAttrs.version}";
```
