From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamtransfer: init at unstable-2024-04-05
Date: Sun, 28 Apr 2024 19:44:55 +0000
Message-ID: <307521.rc1582352337@nixpkgs.nixlore.dev>
In-Reply-To: <307521.patch.d03ed87bd1ea@nixpkgs.nixlore.dev>
References: <307521@nixpkgs.nixlore.dev> <307521.patch.d03ed87bd1ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307521#discussion_r1582352337
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hamtransfer/package.nix b/pkgs/by-name/ha/hamtransfer/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    sqlite
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/downloader $out/bin/hamtransfer-downloader

thanks for making the binary names more unique
