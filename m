From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.consult-gh: 1.0-unstable-2024-08-11 -> 20240824.2055 (Use from MELPA)
Date: Wed, 28 Aug 2024 01:17:40 +0000
Message-ID: <337635.rc1733746374@nixpkgs.nixlore.dev>
In-Reply-To: <337635.rc1732179639@nixpkgs.nixlore.dev>
References: <337635@nixpkgs.nixlore.dev> <337635.rc1732179639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337635#discussion_r1733746374
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -174,6 +174,10 @@ let
>          # upstream issue: missing package version
>          cmake-mode = dontConfigure super.cmake-mode;
>  
> +        consult-gh = super.consult-gh.overrideAttrs(old: {
> +          propagatedUserEnvPkgs = old.propagatedUserEnvPkgs or [ ] ++ [ pkgs.gh ];

Well, since it will be melpified and therefore automated, I relinquish the maintenance :)
