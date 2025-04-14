From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferron: init at 1.0.0
Date: Mon, 14 Apr 2025 11:49:25 +0000
Message-ID: <398547.rc2041981251@nixpkgs.nixlore.dev>
In-Reply-To: <398547.patch.ce43e48c86cf@nixpkgs.nixlore.dev>
References: <398547@nixpkgs.nixlore.dev> <398547.patch.ce43e48c86cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398547#discussion_r2041981251
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/ferron/package.nix b/pkgs/by-name/fe/ferron/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "ferron";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ferronweb";
> +    repo = "ferron";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
