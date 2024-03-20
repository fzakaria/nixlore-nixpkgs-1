From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] devtoolbox: init at 1.1.1 (and dependencies)
Date: Wed, 20 Mar 2024 16:20:09 +0000
Message-ID: <295583.rc1532400350@nixpkgs.nixlore.dev>
In-Reply-To: <295583.rc1532342477@nixpkgs.nixlore.dev>
References: <295583@nixpkgs.nixlore.dev> <295583.rc1532342477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295583#discussion_r1532400350
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devtoolbox/package.nix b/pkgs/by-name/de/devtoolbox/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +      cc0
> +      lgpl3Only
> +      mit
> +      unlicense
> +    ];
> +    mainProgram = "devtoolbox";
> +    maintainers = with maintainers; [ aleksana ];
> +    platforms = platforms.linux; # webkitgtk_6_0 is broken on darwin

Related: https://github.com/NixOS/nixpkgs/pull/295645#discussion_r1525323300
