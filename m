From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] devtoolbox: init at 1.2 (and dependencies)
Date: Sat, 02 Nov 2024 11:49:52 +0000
Message-ID: <353033.rc1826554613@nixpkgs.nixlore.dev>
In-Reply-To: <353033.patch.507bd0ac7bc3@nixpkgs.nixlore.dev>
References: <353033@nixpkgs.nixlore.dev> <353033.patch.507bd0ac7bc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353033#discussion_r1826554613
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devtoolbox/package.nix b/pkgs/by-name/de/devtoolbox/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +      gpl3Plus
> +      cc0
> +      lgpl3Only
> +      mit
> +      unlicense
> +    ];
> +    mainProgram = "devtoolbox";
> +    maintainers = with lib.maintainers; [ aleksana ];

Add yourself to maintainers?
