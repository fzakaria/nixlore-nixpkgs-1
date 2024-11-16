From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] space-cadet-pinball: Improve packaging
Date: Sat, 16 Nov 2024 00:16:34 +0000
Message-ID: <354555.rc1844720201@nixpkgs.nixlore.dev>
In-Reply-To: <354555.patch.5ebcfc742d00@nixpkgs.nixlore.dev>
References: <354555@nixpkgs.nixlore.dev> <354555.patch.5ebcfc742d00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354555#discussion_r1844720201
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/space-cadet-pinball/package.nix b/pkgs/by-name/sp/space-cadet-pinball/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    description = "Reverse engineering of 3D Pinball for Windows – Space Cadet, a game bundled with Windows";
> +    homepage = "https://github.com/k4zmu2a/SpaceCadetPinball";
> +    # The assets are unfree while the code is labeled as MIT
> +    license = with lib.licenses; [
> +      unfree
> +      mit
> +    ];
> +    maintainers = [ lib.maintainers.hqurve ];

You're quite familiar with the derivation now, would you like to add yourself to the maintainers?
