From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immersed-vr: add support for darwin
Date: Mon, 18 Mar 2024 15:04:16 +0000
Message-ID: <290893.rc1528740133@nixpkgs.nixlore.dev>
In-Reply-To: <290893.rc1525402258@nixpkgs.nixlore.dev>
References: <290893@nixpkgs.nixlore.dev> <290893.rc1525402258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290893#discussion_r1528740133
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immersed-vr/package.nix b/pkgs/by-name/im/immersed-vr/package.nix
> @@ -1,27 +1,44 @@
> [...]
> +    x86_64-linux = {
> +      url = "https://web.archive.org/web/20240210075929/https://static.immersed.com/dl/Immersed-x86_64.AppImage";
> +      hash = "sha256-vYk7WHGVOzrrep6vmA58ELa6aDsZFUw5D2StCYP0Ioc=";
> +    };
> +    aarch64-linux = {
> +      url = "https://web.archive.org/web/20240210075929/https://static.immersed.com/dl/Immersed-x86_64.AppImage";
> +      hash = "sha256-HuhoGG2aQ2NcbZlQfUmGUl0IvhXPO5uV7x4WKJRR7Ew=";
> +    };

https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-store-prefetch-file
