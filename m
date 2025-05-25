From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: handle ror2mm:// links
Date: Sun, 25 May 2025 19:10:26 +0000
Message-ID: <410692.rc2106283049@nixpkgs.nixlore.dev>
In-Reply-To: <410692.patch.12f8e1db094b@nixpkgs.nixlore.dev>
References: <410692@nixpkgs.nixlore.dev> <410692.patch.12f8e1db094b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410692#discussion_r2106283049
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix
> @@ -95,11 +95,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        name = "r2modman";
> -      exec = "r2modman";
> +      exec = "r2modman %U";
>        icon = "r2modman";
>        desktopName = "r2modman";
>        comment = finalAttrs.meta.description;
>        categories = [ "Game" ];
> +      mimeTypes = [ "x-scheme-handler/ror2mm" ];

Is this URI scheme used for all games on Thunderstore, or only Risk of Rain 2?
