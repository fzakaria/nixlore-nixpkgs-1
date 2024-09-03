From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] deepin desktop environment: 2024.09 update
Date: Tue, 03 Sep 2024 11:18:20 +0000
Message-ID: <338402.rc1741881658@nixpkgs.nixlore.dev>
In-Reply-To: <338402.patch.686a0ee0ca1f@nixpkgs.nixlore.dev>
References: <338402@nixpkgs.nixlore.dev> <338402.patch.686a0ee0ca1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338402#discussion_r1741881658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/core/dde-file-manager/default.nix b/pkgs/desktops/deepin/core/dde-file-manager/default.nix
> @@ -62,11 +63,21 @@ stdenv.mkDerivation rec {
> [...]
> +      name = "fix-permission-to-execute-dde-file-manager.patch";
> +      url = "https://github.com/linuxdeepin/dde-file-manager/commit/b78cc4bd08dd487f67c5a332a2a2f4d20b3798c7.patch";
> +      hash = "sha256-Tw3iu6sU0rrsM78WGMBpBgvA9YdRTM1ObjCxyM928F4=";
> +    })
> +  ];
>  
>    postPatch = ''
>      patchShebangs .

Can we limit this to a directory or so?
