From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic-unwrapped: 2.16.1 -> 2.17.0
Date: Fri, 23 May 2025 19:08:44 +0000
Message-ID: <410216.rc2105263655@nixpkgs.nixlore.dev>
In-Reply-To: <410216.patch.9a7782a6b325@nixpkgs.nixlore.dev>
References: <410216@nixpkgs.nixlore.dev> <410216.patch.9a7782a6b325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410216#discussion_r2105263655
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
> @@ -17,27 +16,27 @@
> [...]
> -    hash = "sha256-2IQyXULgFoz0rFQ8SwERgMDzzo7pZ3DbqhwrWNYSwRo=";
> +    hash = "sha256-cV0+HZb6g65kGu1zOBueY954ol1bLGW8ddCniwAVWcw=";
>    };
>  
>    nativeBuildInputs = [
>      nodejs
> -    pnpm_9.configHook
> +    pnpm_10.configHook

Goes with above suggested change.
```suggestion
    pnpm.configHook
```
