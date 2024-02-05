From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itm: replace itm-tools
Date: Mon, 05 Feb 2024 01:35:53 +0000
Message-ID: <285957.rc1477552567@nixpkgs.nixlore.dev>
In-Reply-To: <285957.patch.7c82b5144746@nixpkgs.nixlore.dev>
References: <285957@nixpkgs.nixlore.dev> <285957.patch.7c82b5144746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285957#discussion_r1477552567
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itm/package.nix b/pkgs/by-name/it/itm/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    mainProgram = "itm-decode";
> +    description = "ARMv7-M ITM packet protocol decoder library crate and CLI tool.";
> +    homepage = "https://github.com/rtic-scope/itm";
> +    license = with licenses; [asl20 mit];
> +    maintainers = with maintainers; [
> +      marshmallow
> +    ];
> +  };

A nitpick but personally I think it'd look better to remove the `with lib;` and use it like `with lib.licenses`, `with lib.maintainers`, etc though it really is up to personal preference.
