From: "thattemperature" <thattemperature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.holo-layer: init at 0-unstable-2025-06-13
Date: Thu, 10 Jul 2025 09:26:10 +0000
Message-ID: <423955.rc2197116578@nixpkgs.nixlore.dev>
In-Reply-To: <423955.rc2196956140@nixpkgs.nixlore.dev>
References: <423955@nixpkgs.nixlore.dev> <423955.rc2196956140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423955#discussion_r2197116578
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/holo-layer/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/holo-layer/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  # Python dependency
> +  python3,
> +  # Emacs dependencies
> +  markdown-mode,
> +  posframe,
> +  # Updater
> +  unstableGitUpdater,
> +  ...

Thanks for your advice. I have changed my code.
