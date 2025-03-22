From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lime3ds: remove; azahar: init at 2120.1
Date: Sat, 22 Mar 2025 22:38:39 +0000
Message-ID: <392184.rc2008963684@nixpkgs.nixlore.dev>
In-Reply-To: <392184.patch.fd2881f93fac@nixpkgs.nixlore.dev>
References: <392184@nixpkgs.nixlore.dev> <392184.patch.fd2881f93fac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392184#discussion_r2008963684
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +  vulkan-headers,
> +  vulkan-loader,
> +  xorg,
> +  zstd,
> +  enableSdl2Frontend ? true,
> +  SDL2,
> +  enableQt ? true,
> +  kdePackages,

Or just `qt6`
