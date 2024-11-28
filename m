From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init at 7.6.15.4102301
Date: Thu, 28 Nov 2024 07:08:36 +0000
Message-ID: <354928.rc1861617492@nixpkgs.nixlore.dev>
In-Reply-To: <354928.rc1861294506@nixpkgs.nixlore.dev>
References: <354928@nixpkgs.nixlore.dev> <354928.rc1861294506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354928#discussion_r1861617492
X-GitHub-Login: xddxdd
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

Thanks for letting me know. Since OpenSSL 1.1 is a hard dependency for DingTalk, I will close this PR.
