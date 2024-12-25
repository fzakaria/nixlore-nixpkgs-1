From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Wed, 25 Dec 2024 20:42:31 +0000
Message-ID: <368048.rc1897472067@nixpkgs.nixlore.dev>
In-Reply-To: <368048.r2522659028@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev> <368048.r2522659028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#discussion_r1897472067
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,242 @@
> [...]
> +          "Utility"
> +          "TerminalEmulator"
> +          "System"
> +        ];
> +      })
> +    ];
> +
> +    electronVersion = "29.4.6";

Have you tried using the latest Electron version? If it works then there's no reason to do this
