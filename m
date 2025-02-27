From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebuilderd: init at 0.22.1
Date: Thu, 27 Feb 2025 17:51:59 +0000
Message-ID: <343334.rc1974079673@nixpkgs.nixlore.dev>
In-Reply-To: <343334.rc1827060420@nixpkgs.nixlore.dev>
References: <343334@nixpkgs.nixlore.dev> <343334.rc1827060420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343334#discussion_r1974079673
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rebuilderd/package.nix b/pkgs/by-name/re/rebuilderd/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +      bzip2
> +      openssl
> +      shared-mime-info
> +      sqlite
> +      xz
> +      zstd
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [

Fixed
