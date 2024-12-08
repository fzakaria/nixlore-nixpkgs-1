From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fend: 1.5.3 -> 1.5.5
Date: Sun, 08 Dec 2024 16:14:26 +0000
Message-ID: <358850.rc1874941216@nixpkgs.nixlore.dev>
In-Reply-To: <358850.rc1856803924@nixpkgs.nixlore.dev>
References: <358850@nixpkgs.nixlore.dev> <358850.rc1856803924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358850#discussion_r1874941216
X-GitHub-Login: wolfgangwalther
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

Which is fine, because the new SDK works without those.
