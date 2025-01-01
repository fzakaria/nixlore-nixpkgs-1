From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs30.pkgs.aio: Fix build
Date: Wed, 01 Jan 2025 20:02:39 +0000
Message-ID: <370021.rc1900453954@nixpkgs.nixlore.dev>
In-Reply-To: <370021.rc1900450067@nixpkgs.nixlore.dev>
References: <370021@nixpkgs.nixlore.dev> <370021.rc1900450067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370021#discussion_r1900453954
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

> If the error is not nix-specific, please report it to upstream with a reproducing example without nix. Then put the issue link in the comment or add a patch.

good idea, done

> I would put this new entry there.

I hopefully put the file where you suggested. Please tell me if not.
