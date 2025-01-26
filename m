From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.elpaca: init at 0-unstable-2025-01-25
Date: Sun, 26 Jan 2025 17:50:38 +0000
Message-ID: <377021.rc1929832729@nixpkgs.nixlore.dev>
In-Reply-To: <377021.rc1929815639@nixpkgs.nixlore.dev>
References: <377021@nixpkgs.nixlore.dev> <377021.rc1929815639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377021#discussion_r1929832729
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

This is not yet resolved.  Please also add an entry for `elpaca` in the `manual-packages.nix` file like the `lsp-bridge` example I gave.
