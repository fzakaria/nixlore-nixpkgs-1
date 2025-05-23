From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] naev: 0.11.5 -> 0.12.5
Date: Fri, 23 May 2025 06:29:03 +0000
Message-ID: <405748.rc2103896347@nixpkgs.nixlore.dev>
In-Reply-To: <405748.patch.ab80816d9270@nixpkgs.nixlore.dev>
References: <405748@nixpkgs.nixlore.dev> <405748.patch.ab80816d9270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405748#discussion_r2103896347
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/naev/package.nix b/pkgs/by-name/na/naev/package.nix
> @@ -19,21 +24,39 @@
> [...]
> +  version = "0.12.4";
>  
>    src = fetchFromGitHub {
>      owner = "naev";
>      repo = "naev";
> -    rev = "v${version}";
> -    hash = "sha256-vdPkACgLGSTb9E/HZR5KoXn/fro0iHV7hX9kJim1j/M=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
