From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] termineter: init at 1.0.6
Date: Wed, 16 Oct 2024 01:04:59 +0000
Message-ID: <348550.rc1802188493@nixpkgs.nixlore.dev>
In-Reply-To: <348550.patch.dd59dfe8dc69@nixpkgs.nixlore.dev>
References: <348550@nixpkgs.nixlore.dev> <348550.patch.dd59dfe8dc69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348550#discussion_r1802188493
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crcelk/default.nix b/pkgs/development/python-modules/crcelk/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "crcelk" ];
> +
> +  meta = {
> +    description = "A pure Python implementation of the CRC algorithm";

```suggestion
    description = "Pure Python implementation of the CRC algorithm";
```
