From: "Quince-Pie" <Quince-Pie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urbackup-server: init at 2.5.33; nixos/urbackup: init module
Date: Sun, 19 Jan 2025 00:21:57 +0000
Message-ID: <374743.rc1921290264@nixpkgs.nixlore.dev>
In-Reply-To: <374743.rc1921283894@nixpkgs.nixlore.dev>
References: <374743@nixpkgs.nixlore.dev> <374743.rc1921283894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374743#discussion_r1921290264
X-GitHub-Login: Quince-Pie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/urbackup-server/package.nix b/pkgs/by-name/ur/urbackup-server/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    zlib
> +    sqlite
> +    curl
> +    fuse
> +  ];
> +
> +  configureFlags = [
> +    "--enable-embedded-cryptopp"

Will do some testing on that and swap if it's compatible. This part was copied from the client side:
https://github.com/NixOS/nixpkgs/blob/b1b1d927bb592ec2061fd6830d58d4cae0ca92ea/pkgs/by-name/ur/urbackup-client/package.nix#L33
