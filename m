From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] see-cat: init at 0.8.1
Date: Tue, 10 Sep 2024 07:33:30 +0000
Message-ID: <340941.rc1751418588@nixpkgs.nixlore.dev>
In-Reply-To: <340941.patch.a1ba031cd54b@nixpkgs.nixlore.dev>
References: <340941@nixpkgs.nixlore.dev> <340941.patch.a1ba031cd54b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340941#discussion_r1751418588
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/see-cat/package.nix b/pkgs/by-name/se/see-cat/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-4BVnM3SYDHsfjMsrzdFNuQ2jF5nQKa1+QH4Jf4HsXvg=";
> +  };
> +
> +  cargoHash = "sha256-kQkrn7s5UuNSHkAM+hk8mFWDpnHtt8UcyyXGr1m4xkg=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    perl

Try `env.OPENSSL_NO_VENDOR = 1;` and remove this
