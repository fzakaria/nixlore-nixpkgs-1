From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequential: init at 2.6.0
Date: Fri, 16 May 2025 13:57:28 +0000
Message-ID: <405429.rc2093107320@nixpkgs.nixlore.dev>
In-Reply-To: <405429.rc2092684382@nixpkgs.nixlore.dev>
References: <405429@nixpkgs.nixlore.dev> <405429.rc2092684382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405429#discussion_r2093107320
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequential/package.nix b/pkgs/by-name/se/sequential/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +      hash = "sha256-tgpzMAHw266UhKo43GIHFCx/SDq/zIJkWz1TPYTeTzI=";
> +    };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/Applications/Sequential.app
> +    cp -R Sequential.app $out/Applications

I've tested this for Sequential and it doesn't work
