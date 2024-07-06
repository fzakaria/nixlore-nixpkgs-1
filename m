From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfer: init at v0.2.0
Date: Sat, 06 Jul 2024 12:58:53 +0000
Message-ID: <324637.rc1667363857@nixpkgs.nixlore.dev>
In-Reply-To: <324637.rc1667328690@nixpkgs.nixlore.dev>
References: <324637@nixpkgs.nixlore.dev> <324637.rc1667328690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324637#discussion_r1667363857
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surfer/package.nix b/pkgs/by-name/su/surfer/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  buildInputs = [
> +    openssl
> +    wayland
> +    libxkbcommon
> +    libGL
> +    stdenv.cc.cc.libgcc
> +  ];

Surfer also supports MacOS platform however I dont have the hardware to test it. Is there a tool or nix command where I can test the derivation for cross-platform/cross-architecture?

I think I need to use `stdenv.hostPlatform.emulator` or `binfmt` but I just couldn't find the documentation about using these in nixpkgs testing. Or maybe I should just spin up a Qemu VM and install Hackintosh?
