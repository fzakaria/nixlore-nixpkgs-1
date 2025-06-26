From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bolt-launcher: 0.15.0 -> 0.17.0
Date: Thu, 26 Jun 2025 06:39:44 +0000
Message-ID: <420019.rc2168276724@nixpkgs.nixlore.dev>
In-Reply-To: <420019.patch.e6b776fa3659@nixpkgs.nixlore.dev>
References: <420019@nixpkgs.nixlore.dev> <420019.patch.e6b776fa3659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420019#discussion_r2168276724
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
> @@ -151,7 +151,7 @@ buildFHSEnv {
>        Bolt Launcher supports HDOS/RuneLite by default with an optional feature flag for RS3 (enableRS3).
>      '';
>      license = lib.licenses.agpl3Plus;
> -    maintainers = with lib.maintainers; [ nezia ];
> +    maintainers = with lib.maintainers; [ nezia jaspersurmont ];

Better separate this into its own commit, like `bolt-launcher: add jaspersurmont to maintainers`
