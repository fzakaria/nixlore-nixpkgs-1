From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aegisub: 3.3.3 -> 3.4.0
Date: Tue, 26 Nov 2024 10:43:14 +0000
Message-ID: <359027.rc1858241644@nixpkgs.nixlore.dev>
In-Reply-To: <359027.rc1858233528@nixpkgs.nixlore.dev>
References: <359027@nixpkgs.nixlore.dev> <359027.rc1858233528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359027#discussion_r1858241644
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
> @@ -167,5 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
>      mainProgram = "aegisub";
>      maintainers = with lib.maintainers; [ wegank ];
>      platforms = lib.platforms.unix;
> +    # No native wxWidgets and VapourSynth is broken.

It’s already listed as `broken` there (not `badPlatforms`, though, which might be slightly better).
