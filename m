From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] telegram-desktop (and forks): make webkitgtk optional, and update to latest version
Date: Sun, 03 Nov 2024 22:54:00 +0000
Message-ID: <353524.rc1827085261@nixpkgs.nixlore.dev>
In-Reply-To: <353524.rc1827084795@nixpkgs.nixlore.dev>
References: <353524@nixpkgs.nixlore.dev> <353524.rc1827084795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353524#discussion_r1827085261
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
> @@ -0,0 +1,150 @@
> [...]
> +      jemalloc
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      apple-sdk_15
> +      libicns
> +    ];
> +
> +  dontWrapQtApps = true;

ah, ok
