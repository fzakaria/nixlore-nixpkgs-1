From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add new external libs added in 7.1
Date: Fri, 18 Oct 2024 22:54:55 +0000
Message-ID: <348798.rc1807079266@nixpkgs.nixlore.dev>
In-Reply-To: <348798.patch.cb2ef37af34b@nixpkgs.nixlore.dev>
References: <348798@nixpkgs.nixlore.dev> <348798.patch.cb2ef37af34b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348798#discussion_r1807079266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lc/lcevcdec/package.nix b/pkgs/by-name/lc/lcevcdec/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "VN_SDK_FFMPEG_LIBS_PACKAGE" "")
> +    (lib.cmakeBool "VN_SDK_UNIT_TESTS" false)
> +    (lib.cmakeBool "VN_SDK_SAMPLE_SOURCE" false)
> +  ];
> +
> +  outputs = [

same here
