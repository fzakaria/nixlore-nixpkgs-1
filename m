From: "d4rkstar" <d4rkstar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuv: init at 3.0.1-beta.2405292059
Date: Sun, 02 Jun 2024 21:12:06 +0000
Message-ID: <316731.rc1623653564@nixpkgs.nixlore.dev>
In-Reply-To: <316731.rc1623652705@nixpkgs.nixlore.dev>
References: <316731@nixpkgs.nixlore.dev> <316731.rc1623652705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316731#discussion_r1623653564
X-GitHub-Login: d4rkstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13,55 +13,55 @@
> [...]
> -    Add PGP/GPG keys only if you actually use them to sign commits and/or mail.
> +  Add PGP/GPG keys only if you actually use them to sign commits and/or mail.
> 
> -    To get the required PGP/GPG values for a key run
> -    ```shell
> -    gpg --fingerprint <email> | head -n 2
> -    ```
> +  To get the required PGP/GPG values for a key run

Sorry, @AndersonTorres :( Don't know why that happened. Will fix ASAP
