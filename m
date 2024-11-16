From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] space-cadet-pinball: Improve packaging
Date: Sat, 16 Nov 2024 12:16:42 +0000
Message-ID: <354555.rc1844967213@nixpkgs.nixlore.dev>
In-Reply-To: <354555.rc1844720201@nixpkgs.nixlore.dev>
References: <354555@nixpkgs.nixlore.dev> <354555.rc1844720201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354555#discussion_r1844967213
X-GitHub-Login: nadiaholmquist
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

Sure, I can do that.

I'm not yet in the maintainers file. If I want to add myself should I submit that as a commit here or in a different PR?
