From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turn-rs: init at 3.1.0
Date: Mon, 02 Sep 2024 13:01:16 +0000
Message-ID: <338928.rc1740893593@nixpkgs.nixlore.dev>
In-Reply-To: <338928.rc1740619014@nixpkgs.nixlore.dev>
References: <338928@nixpkgs.nixlore.dev> <338928.rc1740619014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338928#discussion_r1740893593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turn-rs/package.nix b/pkgs/by-name/tu/turn-rs/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "mycrl";
> +    repo = "turn-rs";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-AtNvvL/zNqqfCMVG2o8zrT+a1O6BkvKFf1nsvUDrvWs=";
> +  };
> +in
> +rustPlatform.buildRustPackage {
> +  inherit pname version src;

> It only work on mkDeviration.

That's not true. Some other helper functions have support for it but maybe rust's not yet.
