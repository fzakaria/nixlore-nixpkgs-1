From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen-guest-agent: init at 0.3.0
Date: Mon, 11 Dec 2023 23:18:55 +0000
Message-ID: <272966.rc1423229101@nixpkgs.nixlore.dev>
In-Reply-To: <272966.patch.e778c47517a9@nixpkgs.nixlore.dev>
References: <272966@nixpkgs.nixlore.dev> <272966.patch.e778c47517a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272966#discussion_r1423229101
X-GitHub-Login: SuperSandro2000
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

Env variables have, like the other things, usually a space before and after the equals sign and should ideally be under the env attr.
