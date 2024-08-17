From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-parallel: init 1.18.1
Date: Sat, 17 Aug 2024 09:01:51 +0000
Message-ID: <334966.rc1720744080@nixpkgs.nixlore.dev>
In-Reply-To: <334966.rc1720739726@nixpkgs.nixlore.dev>
References: <334966@nixpkgs.nixlore.dev> <334966.rc1720739726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334966#discussion_r1720744080
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-parallel/package.nix b/pkgs/by-name/ru/rust-parallel/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "rust-parallel";
> +    rev = "v${version}";
> +    hash = "sha256-4f/JE8KWYDdLwx+bCSSbz0Cpfy/g3WIaRzqCvUix4t0=";
> +  };
> +
> +  cargoHash = "sha256-bhwA2Acl10Rz5uRxJT+RagDZloeztM2eWJmkHV6Ib6c=";
> +
> +  doCheck = false; # tests hard code /bin/bash

Thanks for that.  I added bash to the inputs
