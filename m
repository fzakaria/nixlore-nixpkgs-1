From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Sun, 05 Nov 2023 15:16:46 +0000
Message-ID: <261103.rc1382594630@nixpkgs.nixlore.dev>
In-Reply-To: <261103.rc1382574921@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev> <261103.rc1382574921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#discussion_r1382594630
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunarvim/package.nix b/pkgs/by-name/lu/lunarvim/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +    ripgrep
> +    tree-sitter
> +    unzip
> +  ];
> +
> +  dontBuild = true;
> +
> +  installPhase = ''

Let me know if this is what you meant.
