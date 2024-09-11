From: "Hentioe" <Hentioe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphicsmagick: add heif support
Date: Wed, 11 Sep 2024 14:52:16 +0000
Message-ID: <341202.rc1754833403@nixpkgs.nixlore.dev>
In-Reply-To: <341202.rc1754727460@nixpkgs.nixlore.dev>
References: <341202@nixpkgs.nixlore.dev> <341202.rc1754727460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341202#discussion_r1754833403
X-GitHub-Login: Hentioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphicsmagick/package.nix b/pkgs/by-name/gr/graphicsmagick/package.nix
> @@ -47,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
>      libwebp
>      libxml2
>      zlib
> -  ];
> +  ] ++ lib.optional libheifSupport libheif;

You are right, it has been changed.
