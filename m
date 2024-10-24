From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 14:23:58 +0000
Message-ID: <350736.rc1815093624@nixpkgs.nixlore.dev>
In-Reply-To: <350736.rc1815075995@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev> <350736.rc1815075995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#discussion_r1815093624
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -0,0 +1,660 @@
> [...]
> +        "x86_64-linux"
> +        "aarch64-linux"
> +      ]
> +      ++ lib.optionals atLeast11 [
> +        "armv7l-linux"
> +        "armv6l-linux"
> +        "powerpc64le-linux"
> +      ];

Sure, no problem.
