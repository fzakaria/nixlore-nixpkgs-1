From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init at 7.6.15.4102301
Date: Wed, 27 Nov 2024 22:13:08 +0000
Message-ID: <354928.rc1861294506@nixpkgs.nixlore.dev>
In-Reply-To: <354928.patch.f4a94cd4b87a@nixpkgs.nixlore.dev>
References: <354928@nixpkgs.nixlore.dev> <354928.patch.f4a94cd4b87a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354928#discussion_r1861294506
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
> @@ -0,0 +1,234 @@
> [...]
> +  libxkbcommon,
> +  mesa,
> +  mtdev,
> +  nghttp2,
> +  nspr,
> +  nss,
> +  openldap,
> +  openssl_1_1,

OpenSSL 1.1 will be dropped #269713
