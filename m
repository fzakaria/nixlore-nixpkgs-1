From: "Quince-Pie" <Quince-Pie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urbackup-server: init at 2.5.33; nixos/urbackup: init module
Date: Sun, 19 Jan 2025 02:02:55 +0000
Message-ID: <374743.rc1921343930@nixpkgs.nixlore.dev>
In-Reply-To: <374743.rc1921283894@nixpkgs.nixlore.dev>
References: <374743@nixpkgs.nixlore.dev> <374743.rc1921283894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374743#discussion_r1921343930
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

Done
