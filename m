From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feather: init at 2.5.2
Date: Wed, 08 Nov 2023 20:44:29 +0000
Message-ID: <265694.rc1387179524@nixpkgs.nixlore.dev>
In-Reply-To: <265694.rc1384801881@nixpkgs.nixlore.dev>
References: <265694@nixpkgs.nixlore.dev> <265694.rc1384801881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265694#discussion_r1387179524
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feather/package.nix b/pkgs/by-name/fe/feather/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    "-DProtobuf_PROTOC_EXECUTABLE=${lib.getExe protobuf}"
> +    "-DReadline_INCLUDE_DIR=${lib.getDev readline}/include/readline"
> +    "-DReadline_LIBRARY=${lib.getLib readline}/lib/libreadline.so"
> +    "-DReadline_ROOT_DIR=${lib.getDev readline}"
> +    "-DTOR_DIR=${lib.makeBinPath [ tor ]}"
> +    "-DTOR_VERSION=${tor.version}"
> +  ];
> +

That's so cool, thanks
