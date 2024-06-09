From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nchat:_3.67_=E2=86=92_4.86?=
Date: Sun, 09 Jun 2024 10:36:07 +0000
Message-ID: <318096.rc1632230322@nixpkgs.nixlore.dev>
In-Reply-To: <318096.rc1632090851@nixpkgs.nixlore.dev>
References: <318096@nixpkgs.nixlore.dev> <318096.rc1632090851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318096#discussion_r1632230322
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/nchat/package.nix b/pkgs/by-name/nc/nchat/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +      sqlite
> +      zlib
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      AppKit
> +      Cocoa
> +      Foundation
> +    ];

@isabelroses  Applied suggestion!
