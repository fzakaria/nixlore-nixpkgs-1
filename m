From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fvm: init at 3.2.1
Date: Fri, 27 Dec 2024 13:40:23 +0000
Message-ID: <368392.rc1898518194@nixpkgs.nixlore.dev>
In-Reply-To: <368392.rc1898512822@nixpkgs.nixlore.dev>
References: <368392@nixpkgs.nixlore.dev> <368392.rc1898512822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368392#discussion_r1898518194
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fv/fvm/package.nix b/pkgs/by-name/fv/fvm/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  nativeBuildInputs = [
> +    clang
> +    pkg-config
> +    gtk3
> +    cmake
> +  ];
> +
> +  shellHook = ''

It is very likely that once you add `gtk3` to `buildInputs`, this becomes unnecessary.
