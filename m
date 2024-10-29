From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `recutils`: Encryption support, UUID support, Bash builtins
Date: Tue, 29 Oct 2024 22:56:55 +0000
Message-ID: <351773.rc1821627107@nixpkgs.nixlore.dev>
In-Reply-To: <351773.patch.77e48f97fb95@nixpkgs.nixlore.dev>
References: <351773@nixpkgs.nixlore.dev> <351773.patch.77e48f97fb95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351773#discussion_r1821627107
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recutils/package.nix b/pkgs/by-name/re/recutils/package.nix
> @@ -4,6 +4,16 @@
> [...]
> +, withEncryption ? true
> +, libgcrypt
> +, libgpg-error
> +
> +, withUuid ? true
> +, libuuid
> +
> +, withBashBuiltins ? true

Because Bash builtins are uncommonly used, it may be better to default to `false` here.
