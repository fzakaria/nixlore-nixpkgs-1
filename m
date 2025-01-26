From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.elpaca: init at 0-unstable-2025-01-25
Date: Sun, 26 Jan 2025 16:35:25 +0000
Message-ID: <377021.rc1929815639@nixpkgs.nixlore.dev>
In-Reply-To: <377021.patch.51d8894fbc3d@nixpkgs.nixlore.dev>
References: <377021@nixpkgs.nixlore.dev> <377021.patch.51d8894fbc3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377021#discussion_r1929815639
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
> @@ -0,0 +1,24 @@
> +{
> +  melpaBuild,
> +  fetchFromGitHub,
> +  git,

It fails to build.  Please make sure this `git` is `pkgs.git` instead of `emacs.pkgs.git`.  Example: https://github.com/NixOS/nixpkgs/blob/4010f08a6b4a2f9a41193779aaec324fbecb3143/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix#L21
