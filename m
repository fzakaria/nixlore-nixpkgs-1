From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libplacebo: 5.264.1 -> 6.338.1
Date: Wed, 29 Nov 2023 19:34:56 +0000
Message-ID: <269415.rc1409778579@nixpkgs.nixlore.dev>
In-Reply-To: <269415.rc1409338545@nixpkgs.nixlore.dev>
References: <269415@nixpkgs.nixlore.dev> <269415.rc1409338545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269415#discussion_r1409778579
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libplacebo/generic.nix b/pkgs/development/libraries/libplacebo/generic.nix
> @@ -44,7 +47,7 @@ stdenv.mkDerivation rec {
>      xorg.libX11
>      libunwind
>      libdovi
> -  ];
> +  ] ++ lib.optionals (lib.versionAtLeast version "6.338") [ xxHash ];

Yep
