From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ophcrack-cli: init at 3.8.0
Date: Fri, 05 Apr 2024 01:29:10 +0000
Message-ID: <290113.rc1552657136@nixpkgs.nixlore.dev>
In-Reply-To: <290113.patch.0fee8b9f9f6f@nixpkgs.nixlore.dev>
References: <290113@nixpkgs.nixlore.dev> <290113.patch.0fee8b9f9f6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290113#discussion_r1552657136
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack-cli/package.nix b/pkgs/by-name/op/ophcrack-cli/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    zlib
> +    openssl
> +    freetype
> +    pkg-config
> +    gcc

stdenv already has `gcc`

https://nixos.org/manual/nixpkgs/stable/#sec-using-stdenv
