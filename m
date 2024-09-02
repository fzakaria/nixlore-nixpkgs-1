From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turn-rs: init at 3.1.0
Date: Mon, 02 Sep 2024 09:13:39 +0000
Message-ID: <338928.rc1740586955@nixpkgs.nixlore.dev>
In-Reply-To: <338928.rc1740407407@nixpkgs.nixlore.dev>
References: <338928@nixpkgs.nixlore.dev> <338928.rc1740407407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338928#discussion_r1740586955
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turn-rs/package.nix b/pkgs/by-name/tu/turn-rs/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-AtNvvL/zNqqfCMVG2o8zrT+a1O6BkvKFf1nsvUDrvWs=";
> +  };
> +in
> +rustPlatform.buildRustPackage {
> +  inherit pname version src;
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

That's what I want to do.
