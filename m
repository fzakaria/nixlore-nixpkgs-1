From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fend: 1.5.3 -> 1.5.5
Date: Mon, 25 Nov 2024 15:21:09 +0000
Message-ID: <358850.rc1856803924@nixpkgs.nixlore.dev>
In-Reply-To: <358850.patch.2d59c247599f@nixpkgs.nixlore.dev>
References: <358850@nixpkgs.nixlore.dev> <358850.patch.2d59c247599f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358850#discussion_r1856803924
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fend/package.nix b/pkgs/by-name/fe/fend/package.nix
> @@ -1,36 +1,44 @@
> [...]
> +    pkg-config
> +    copyDesktopItems
> +  ];
> +
> +  buildInputs = [
> +    pkg-config
> +    openssl
> +  ];

The additional dependency for Darwin was lost from here.
