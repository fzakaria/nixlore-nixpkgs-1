From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-term: 1.0.0-alpha.5.1 -> 1.0.0-alpha.6
Date: Thu, 27 Feb 2025 11:17:30 +0000
Message-ID: <384693.rc1973383048@nixpkgs.nixlore.dev>
In-Reply-To: <384693.r2647444547@nixpkgs.nixlore.dev>
References: <384693@nixpkgs.nixlore.dev> <384693.r2647444547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384693#discussion_r1973383048
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-edit/package.nix b/pkgs/by-name/co/cosmic-edit/package.nix
> @@ -34,7 +34,7 @@ rustPlatform.buildRustPackage rec {
>  
>    # COSMIC applications now uses vergen for the About page
>    # Update the COMMIT_DATE to match when the commit was made
> -  env.VERGEN_GIT_COMMIT_DATE = "2025-01-14";
> +  env.VERGEN_GIT_COMMIT_DATE = "2025-02-21";

```suggestion
  env.VERGEN_GIT_COMMIT_DATE = "2025-01-14";
```
