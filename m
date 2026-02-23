From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmllint hook 3: the hookening
Date: Mon, 23 Feb 2026 12:40:45 +0000
Message-ID: <318190.rc2840662101@nixpkgs.nixlore.dev>
In-Reply-To: <318190.patch.47b508b2c89d@nixpkgs.nixlore.dev>
References: <318190@nixpkgs.nixlore.dev> <318190.patch.47b508b2c89d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318190#discussion_r2840662101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/plasma-keyboard/default.nix b/pkgs/kde/plasma/plasma-keyboard/default.nix
> @@ -20,4 +20,6 @@ mkKdeDerivation {
>      # FIXME: fix this upstream? This should probably be XDG_DATA_DIRS
>      "--set QT_VIRTUALKEYBOARD_HUNSPELL_DATA_PATH /run/current-system/sw/share/hunspell/"
>    ];
> +
> +  dontQmlLint = true;

Generally I think we should add a really short comment why we set those.
