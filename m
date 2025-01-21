From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: remove AndersonTorres from maintainership
Date: Tue, 21 Jan 2025 09:31:18 +0000
Message-ID: <375416.rc1923365961@nixpkgs.nixlore.dev>
In-Reply-To: <375416.patch.e33e115ceb97@nixpkgs.nixlore.dev>
References: <375416@nixpkgs.nixlore.dev> <375416.patch.e33e115ceb97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375416#discussion_r1923365961
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
> @@ -73,6 +73,6 @@ melpaBuild (finalAttrs: {
>      '';
>      license = lib.licenses.gpl3Plus;
>      mainProgram = "cask";
> -    maintainers = with lib.maintainers; [ AndersonTorres ];
> +    maintainers = with lib.maintainers; [ ];

If you are the only maintainer of an elisp package, could you also remove its update script so that r-ryantm probably will not open new bump PRs for it.  Those PRs of packages with no maintainers only add "noise" to the Emacs team.
