From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacsPackages.idris2-mode: updateScript
Date: Sun, 28 Jul 2024 08:46:49 +0000
Message-ID: <329673.rc1694186873@nixpkgs.nixlore.dev>
In-Reply-To: <329673@nixpkgs.nixlore.dev>
References: <329673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329673#discussion_r1694186873
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/idris2-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/idris2-mode/default.nix
> @@ -20,10 +21,12 @@ melpaBuild rec {
> [...]
> +  passthru.updateScript = gitUpdater { };
> +
>    meta = {
>      homepage = "https://github.com/idris-community/idris2-mode";
>      description = "Emacs mode for editing Idris 2 code";
>      license = lib.licenses.gpl3Only;
> -    maintainers = with lib.maintainers; [ wuyoli ];
> +    maintainers = with lib.maintainers; [ AndersonTorres ];

What about co-maintaining?

From your commit message:
> wuyoli is inactive from at least one year

They created a [PR] last month.  I am a bit confused about "at least one year".



[PR]: https://github.com/NixOS/nixpkgs/pull/323443
