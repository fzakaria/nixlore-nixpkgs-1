From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: remove AndersonTorres from maintainership
Date: Wed, 22 Jan 2025 00:16:05 +0000
Message-ID: <375416.rc1924519412@nixpkgs.nixlore.dev>
In-Reply-To: <375416.rc1923365961@nixpkgs.nixlore.dev>
References: <375416@nixpkgs.nixlore.dev> <375416.rc1923365961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375416#discussion_r1924519412
X-GitHub-Login: AndersonTorres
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

Done.
