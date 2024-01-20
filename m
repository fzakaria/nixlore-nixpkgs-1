From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: general option improvements
Date: Sat, 20 Jan 2024 14:43:15 +0000
Message-ID: <281605.rc1460476686@nixpkgs.nixlore.dev>
In-Reply-To: <281605.patch.cfb8f44c8c36@nixpkgs.nixlore.dev>
References: <281605@nixpkgs.nixlore.dev> <281605.patch.cfb8f44c8c36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281605#discussion_r1460476686
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -703,8 +708,10 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      license = with licenses; [ lgpl21Plus ]

I don't know how license works (IANAL), but it looks a bit self-contradictory to include free licenses with unfree ones.
It should be something like "if unfree components were selected then license is unfree; else, insert free licenses accordingly".
