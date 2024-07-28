From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Treewide: remove inactive maintainer viric
Date: Sun, 28 Jul 2024 14:56:03 +0000
Message-ID: <330232.rc1694263952@nixpkgs.nixlore.dev>
In-Reply-To: <330232.rc1694256791@nixpkgs.nixlore.dev>
References: <330232@nixpkgs.nixlore.dev> <330232.rc1694256791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330232#discussion_r1694263952
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lingot/default.nix b/pkgs/applications/audio/lingot/default.nix
> @@ -46,6 +46,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.nongnu.org/lingot/";
>      license = lib.licenses.gpl2Plus;
>      platforms = with lib.platforms; linux;
> -    maintainers = with lib.maintainers; [ viric ];
> +    maintainers = with lib.maintainers; [ ];

This is a bad problem from GitHub: it does not allow edits from upstream maintainers when the PR comes from an organization.
