From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add new external libs added in 7.1
Date: Sat, 19 Oct 2024 07:41:11 +0000
Message-ID: <348798.rc1807229884@nixpkgs.nixlore.dev>
In-Reply-To: <348798.rc1807079112@nixpkgs.nixlore.dev>
References: <348798@nixpkgs.nixlore.dev> <348798.rc1807079112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348798#discussion_r1807229884
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vv/vvenc/package.nix b/pkgs/by-name/vv/vvenc/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "VVENC_INSTALL_FULLFEATURE_APP" true)
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
> +  ];
> +
> +  outputs = [

did not know that, thanks for the info :)
