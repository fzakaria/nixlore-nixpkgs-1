From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qqmusic: init at 1.1.5
Date: Thu, 28 Nov 2024 08:40:11 +0000
Message-ID: <312961.rc1861738680@nixpkgs.nixlore.dev>
In-Reply-To: <312961.rc1861610361@nixpkgs.nixlore.dev>
References: <312961@nixpkgs.nixlore.dev> <312961.rc1861610361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312961#discussion_r1861738680
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    xorg.libXtst
> +  ];
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +
> +    ar x $src
> +    tar xf data.tar.xz

I suggest use dpkg because it may not compress as data.tar.xz when updating.
