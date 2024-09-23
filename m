From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] emacsPackages: fix build for a few hundred packages
Date: Mon, 23 Sep 2024 17:57:43 +0000
Message-ID: <343925.rc1771866639@nixpkgs.nixlore.dev>
In-Reply-To: <343925.patch.207d89c1e7f0@nixpkgs.nixlore.dev>
References: <343925@nixpkgs.nixlore.dev> <343925.patch.207d89c1e7f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343925#discussion_r1771866639
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -733,6 +733,9 @@ let
>            })
>            else super.osx-dictionary;
>  
> +        # https://github.com/skeeto/at-el/issues/9

Upstream fixup?
https://github.com/skeeto/at-el/commit/0489e15cd0bc2fd9da56a4147f9083c6d816ebb9
