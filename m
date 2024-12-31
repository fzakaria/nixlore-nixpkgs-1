From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freebsd: fix clang 19 build and improve overridability again
Date: Tue, 31 Dec 2024 03:53:45 +0000
Message-ID: <360313.rc1899902517@nixpkgs.nixlore.dev>
In-Reply-To: <360313.rc1864140750@nixpkgs.nixlore.dev>
References: <360313@nixpkgs.nixlore.dev> <360313.rc1864140750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360313#discussion_r1899902517
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
> @@ -115,7 +116,8 @@ mkDerivation {
>  
>        # idk bro
>        "sys/sys/kbio.h"
> -    ];
> +    ]
> +    ++ extraSrc;

I still don't like it but I'm going to approve this since I can't figure out anything better and the change is needed.
