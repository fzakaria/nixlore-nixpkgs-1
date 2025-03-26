From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yay: init at 12.4.2
Date: Wed, 26 Mar 2025 06:07:58 +0000
Message-ID: <390689.rc2013449256@nixpkgs.nixlore.dev>
In-Reply-To: <390689.patch.56d31751e3b8@nixpkgs.nixlore.dev>
References: <390689@nixpkgs.nixlore.dev> <390689.patch.56d31751e3b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390689#discussion_r2013449256
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yay/package.nix b/pkgs/by-name/ya/yay/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  pacman,
> +  libarchive,
> +  installShellFiles,
> +}:
> +
> +buildGoModule rec {

Please rebase on master and use finalAttrs.
