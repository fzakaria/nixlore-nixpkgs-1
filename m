From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Treewide: remove inactive maintainer viric
Date: Sun, 28 Jul 2024 14:30:28 +0000
Message-ID: <330232.rc1694258954@nixpkgs.nixlore.dev>
In-Reply-To: <330232.rc1694256791@nixpkgs.nixlore.dev>
References: <330232@nixpkgs.nixlore.dev> <330232.rc1694256791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330232#discussion_r1694258954
X-GitHub-Login: Mic92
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

Mhm. I was hoping, I could just commit these straight to the branch, it it seems like github no longer allows me to add those.
