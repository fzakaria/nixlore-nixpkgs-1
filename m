From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panda3ds: init at 0.8.0-unstable-2024-11-12
Date: Thu, 14 Nov 2024 15:18:19 +0000
Message-ID: <355669.rc1842405408@nixpkgs.nixlore.dev>
In-Reply-To: <355669.patch.31eae88e3634@nixpkgs.nixlore.dev>
References: <355669@nixpkgs.nixlore.dev> <355669.patch.31eae88e3634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355669#discussion_r1842405408
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/panda3ds/package.nix b/pkgs/by-name/pa/panda3ds/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +    # "-DENABLE_TESTS=ON"
> +  ];
> +
> +  meta = {
> +    description = "HLE 3DS emulator" + lib.optionalString withQtGui " (Qt GUI)";
> +    longDescription = ''
> +      Panda3DS is an HLE, red-panda-themed Nintendo 3DS emulator written in C++ which started out as a fun project out
> +       of curiosity, but evolved into something that can sort of play games!

Judging by the sheer amount of overrides, I think it would be nice to document them here :p
