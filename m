From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `recutils`: Encryption support, UUID support, Bash builtins
Date: Wed, 30 Oct 2024 00:12:24 +0000
Message-ID: <351773.rc1821683088@nixpkgs.nixlore.dev>
In-Reply-To: <351773.rc1821627107@nixpkgs.nixlore.dev>
References: <351773@nixpkgs.nixlore.dev> <351773.rc1821627107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351773#discussion_r1821683088
X-GitHub-Login: AndersonTorres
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

I think it should be true by default. It will hurt no one.
