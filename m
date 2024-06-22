From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_20: 20.14.0 -> 20.15.0
Date: Sat, 22 Jun 2024 14:44:18 +0000
Message-ID: <321292.rc1649715391@nixpkgs.nixlore.dev>
In-Reply-To: <321292.patch.c1a9808e31ab@nixpkgs.nixlore.dev>
References: <321292@nixpkgs.nixlore.dev> <321292.patch.c1a9808e31ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321292#discussion_r1649715391
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
> @@ -8,8 +8,8 @@ let
>  in
>  buildNodejs {
>    inherit enableNpm;
> -  version = "20.14.0";
> -  sha256 = "sha256-CGVQKPDYQ26IFj+RhgRNY10/Nqhe5Sjza9BbbF5Gwbs=";
> +  version = "20.15.0";
> +  sha256 = "sha256-D0p6BRw12V65BejLKqQ8XUArExIDkI/mM+s8+gUO+Qc=";

```suggestion
  hash = "sha256-D0p6BRw12V65BejLKqQ8XUArExIDkI/mM+s8+gUO+Qc=";
```
