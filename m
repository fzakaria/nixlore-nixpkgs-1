From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-wanxiang: init at 6.7.8
Date: Tue, 13 May 2025 15:49:50 +0000
Message-ID: <406648.rc2087151472@nixpkgs.nixlore.dev>
In-Reply-To: <406648.patch.3b9b68b92d26@nixpkgs.nixlore.dev>
References: <406648@nixpkgs.nixlore.dev> <406648.patch.3b9b68b92d26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406648#discussion_r2087151472
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-wanxiang/package.nix b/pkgs/by-name/ri/rime-wanxiang/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  fetchFromGitHub,
> +  stdenvNoCC,
> +  librime,
> +  rime-data,
> +  nix-update-script,
> +}:
> +
> +lib.warnOnInstantiate

This warnings causes CI to fail, it needs to be handled differently.
