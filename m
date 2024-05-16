From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.6.0 -> 0.8.0; rocksdb_8_11: init at 8.11.4
Date: Thu, 16 May 2024 09:42:07 +0000
Message-ID: <304812.rc1603002452@nixpkgs.nixlore.dev>
In-Reply-To: <304812.rc1602192451@nixpkgs.nixlore.dev>
References: <304812@nixpkgs.nixlore.dev> <304812.rc1602192451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304812#discussion_r1603002452
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +, stdenv
> +, darwin
> +, nix-update-script
> +, nixosTests
> +, rocksdb_8_11
> +}:
> +
> +let

good point, fixed it :)
