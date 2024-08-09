From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: add amf support
Date: Fri, 09 Aug 2024 05:59:22 +0000
Message-ID: <300764.rc1710803380@nixpkgs.nixlore.dev>
In-Reply-To: <300764.rc1710617829@nixpkgs.nixlore.dev>
References: <300764@nixpkgs.nixlore.dev> <300764.rc1710617829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300764#discussion_r1710803380
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amf/package.nix b/pkgs/by-name/am/amf/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  nativeBuildInputs = [
> +    dpkg
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = [
> +    libdrm
> +    stdenv.cc.cc

This is actually not needed as it gets propagated from amdenc.
