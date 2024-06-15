From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebox: init at 0.13.0; nixos/homebox: init
Date: Sat, 15 Jun 2024 13:49:20 +0000
Message-ID: <320060.rc1641175842@nixpkgs.nixlore.dev>
In-Reply-To: <320060.patch.4be8e799dba7@nixpkgs.nixlore.dev>
References: <320060@nixpkgs.nixlore.dev> <320060.patch.4be8e799dba7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320060#discussion_r1641175842
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +
> +      runHook postBuild
> +    '';
> +    env.NUXT_TELEMETRY_DISABLED = 1;
> +
> +    nativeBuildInputs = [
> +      nodePackages.pnpm
> +      #breakpointHook

assume this was just there for debugging, but

```suggestion
```
