From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen-guest-agent: init at 0.3.0
Date: Tue, 12 Dec 2023 08:08:10 +0000
Message-ID: <272966.rc1423595506@nixpkgs.nixlore.dev>
In-Reply-To: <272966.rc1423229101@nixpkgs.nixlore.dev>
References: <272966@nixpkgs.nixlore.dev> <272966.rc1423229101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272966#discussion_r1423595506
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/xen-guest-agent/default.nix b/pkgs/tools/virtualization/xen-guest-agent/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = pname;
> +    rev = "e6e165e74ce161704af7c96966a26f62a93bdbed";
> +    hash = "sha256-MUcYtrLJdTkcgBtjHv1wcOJQxK0xNb9SItEo6yBWJMU=";
> +  };
> +
> +  cargoHash = "sha256-pov7+mmlpu/PnbtY40yWh9KskbcP3SDpVailarARY6E=";
> +
> +  LIBCLANG_PATH="${llvmPackages.libclang.lib}/lib";

fixed, thank you!
