From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gui-for-singbox: init at 1.8.9
Date: Sat, 02 Nov 2024 17:27:08 +0000
Message-ID: <351914.rc1826605848@nixpkgs.nixlore.dev>
In-Reply-To: <351914.patch.3ed37b77a591@nixpkgs.nixlore.dev>
References: <351914@nixpkgs.nixlore.dev> <351914.patch.3ed37b77a591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351914#discussion_r1826605848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/gui-for-singbox/package.nix b/pkgs/by-name/gu/gui-for-singbox/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +      keywords = [
> +        "Proxy"
> +      ];
> +    })
> +  ];
> +
> +  postUnpack = ''
> +    cp -r ${frontend} $sourceRoot/frontend/dist

Can we use a symlink here?
