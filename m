From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jnv: init at 0.1.2
Date: Wed, 20 Mar 2024 15:18:37 +0000
Message-ID: <297476.rc1532279712@nixpkgs.nixlore.dev>
In-Reply-To: <297476.r1949206116@nixpkgs.nixlore.dev>
References: <297476@nixpkgs.nixlore.dev> <297476.r1949206116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297476#discussion_r1532279712
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jnv/default.nix b/pkgs/development/tools/jnv/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    autoconf
> +    automake
> +    clang
> +    libclang
> +    libtool
> +  ];
> +
> +  cargoPatches = [

And don't forget about the cargoLock.lockFile attribute!

https://github.com/NixOS/nixpkgs/blob/e671d3bbbda9b2bec8fa119aa1ff46499118ef17/doc/languages-frameworks/rust.section.md#importing-a-cargolock-file-importing-a-cargolock-file
