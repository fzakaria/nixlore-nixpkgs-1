From: "nealfennimore" <nealfennimore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jnv: init at 0.1.2
Date: Thu, 21 Mar 2024 18:11:38 +0000
Message-ID: <297476.rc1534410749@nixpkgs.nixlore.dev>
In-Reply-To: <297476.rc1532327168@nixpkgs.nixlore.dev>
References: <297476@nixpkgs.nixlore.dev> <297476.rc1532327168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297476#discussion_r1534410749
X-GitHub-Login: nealfennimore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jn/jnv/package.nix b/pkgs/by-name/jn/jnv/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    libtool
> +  ];
> +
> +  cargoPatches = [
> +    ./cargo-lock.patch
> +  ];
> +
> +  LIBCLANG_PATH = "${libclang.lib}/lib";

That worked! Updated
