From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs30.pkgs.aio: Fix build
Date: Thu, 02 Jan 2025 05:54:21 +0000
Message-ID: <370021.rc1900559387@nixpkgs.nixlore.dev>
In-Reply-To: <370021.rc1900450067@nixpkgs.nixlore.dev>
References: <370021@nixpkgs.nixlore.dev> <370021.rc1900450067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370021#discussion_r1900559387
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -146,6 +146,9 @@ let
>            '';
>          });
>  
> +        # native compilation error
> +        aio = ignoreCompilationError super.aio;

Ok for me. The last commit was 5 years ago so I don't have much hope.
