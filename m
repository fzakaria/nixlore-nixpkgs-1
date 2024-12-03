From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/{gnome,pantheon,cinnamon,budgie}: Standardize notExcluded
Date: Tue, 03 Dec 2024 17:06:21 +0000
Message-ID: <360817.rc1868099461@nixpkgs.nixlore.dev>
In-Reply-To: <360817.patch.4ceb6ecb9ed4@nixpkgs.nixlore.dev>
References: <360817@nixpkgs.nixlore.dev> <360817.patch.4ceb6ecb9ed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360817#discussion_r1868099461
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -343,6 +343,25 @@ utils = rec {
> [...]
> +       enableByPackageName file-roller [ file-roller totem ]
> +       => false
> +
> +     Example:
> +       enableByPackageName nautilus [ file-roller totem ]
> +       => true
> +  */
> +  enableByPackageName = package: packagesToDisable:

Also the name is probably too confusing.
