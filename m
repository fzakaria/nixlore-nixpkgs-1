From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_pop-wallpapers:_1.0.5_=E2=86=92_1.0.5-unstable-?= =?utf-8?q?2025-06-24?=
Date: Mon, 23 Jun 2025 07:15:21 +0000
Message-ID: <419142.rc2160886118@nixpkgs.nixlore.dev>
In-Reply-To: <419142.patch.74a55427badc@nixpkgs.nixlore.dev>
References: <419142@nixpkgs.nixlore.dev> <419142.patch.74a55427badc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419142#discussion_r2160886118
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pop-wallpapers/package.nix b/pkgs/by-name/po/pop-wallpapers/package.nix
> @@ -77,7 +85,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        # tony-webster-97532.jpg
>        publicDomain
>      ];
> -    maintainers = with lib.maintainers; [ pandapip1 ];
> +    maintainers = with lib.maintainers; [
> +      normalcea
> +      pandapip1
> +    ];

And better separate this into its own commit
