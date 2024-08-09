From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: add amf support
Date: Fri, 09 Aug 2024 03:01:18 +0000
Message-ID: <300764.rc1710617829@nixpkgs.nixlore.dev>
In-Reply-To: <300764.patch.999df5035f41@nixpkgs.nixlore.dev>
References: <300764@nixpkgs.nixlore.dev> <300764.patch.999df5035f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300764#discussion_r1710617829
X-GitHub-Login: Atemu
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

Same question here.
