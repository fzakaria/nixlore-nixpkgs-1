From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: add amf support
Date: Fri, 09 Aug 2024 03:01:10 +0000
Message-ID: <300764.rc1710617687@nixpkgs.nixlore.dev>
In-Reply-To: <300764.patch.63827efb6c92@nixpkgs.nixlore.dev>
References: <300764@nixpkgs.nixlore.dev> <300764.patch.63827efb6c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300764#discussion_r1710617687
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amdenc/package.nix b/pkgs/by-name/am/amdenc/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    dpkg
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = [ stdenv.cc.cc ];

What do we need a C compiler for here and why does it need to be built for the hostPlatform?
