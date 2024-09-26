From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kty: init at 0.3.1
Date: Thu, 26 Sep 2024 07:56:29 +0000
Message-ID: <343264.rc1776567340@nixpkgs.nixlore.dev>
In-Reply-To: <343264.rc1776542885@nixpkgs.nixlore.dev>
References: <343264@nixpkgs.nixlore.dev> <343264.rc1776542885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343264#discussion_r1776567340
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kt/kty/package.nix b/pkgs/by-name/kt/kty/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  env = {
> +    OPENSSL_NO_VENDOR = 1;
> +  };
> +
> +  buildInputs = [
> +    openssl
> +  ];

@Aleksanaa Solved.
