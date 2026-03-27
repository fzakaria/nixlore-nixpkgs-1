From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaiasky: init at 3.7.1
Date: Fri, 27 Mar 2026 15:36:02 +0000
Message-ID: <390356.rc3001707467@nixpkgs.nixlore.dev>
In-Reply-To: <390356.patch.ee19f70a5003@nixpkgs.nixlore.dev>
References: <390356@nixpkgs.nixlore.dev> <390356.patch.ee19f70a5003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390356#discussion_r3001707467
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gaiasky/package.nix b/pkgs/by-name/ga/gaiasky/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gaiasky";
> +  version = "3.7.1";
> +  src = fetchFromCodeberg {
> +    owner = "gaiasky";
> +    repo = "gaiasky";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
