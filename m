From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: switch to openexr_3
Date: Sun, 26 Jan 2025 16:45:08 +0000
Message-ID: <375774.rc1929817576@nixpkgs.nixlore.dev>
In-Reply-To: <375774.patch.c312f6f8187e@nixpkgs.nixlore.dev>
References: <375774@nixpkgs.nixlore.dev> <375774.patch.c312f6f8187e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375774#discussion_r1929817576
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -28,8 +28,7 @@
>  , enableWebP ? true
>  , libwebp
>  , enableEXR ? !stdenv.hostPlatform.isDarwin
> -, openexr
> -, ilmbase
> +, openexr_3

note: this is going to be switched back to `openexr` in #367406
