From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: general option improvements
Date: Sat, 20 Jan 2024 15:29:02 +0000
Message-ID: <281605.rc1460499093@nixpkgs.nixlore.dev>
In-Reply-To: <281605.rc1460476686@nixpkgs.nixlore.dev>
References: <281605@nixpkgs.nixlore.dev> <281605.rc1460476686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281605#discussion_r1460499093
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -703,8 +708,10 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      license = with licenses; [ lgpl21Plus ]

I think its still useful to know if there is lgpl/gpl code included in a binary even if the resulting binary is unfree (which is not even true in all cases where the unfree option is enabled)
