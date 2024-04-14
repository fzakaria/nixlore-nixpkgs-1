From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kittysay: init at 0.5.0
Date: Sun, 14 Apr 2024 16:31:51 +0000
Message-ID: <303823.rc1564801969@nixpkgs.nixlore.dev>
In-Reply-To: <303823.rc1564783725@nixpkgs.nixlore.dev>
References: <303823@nixpkgs.nixlore.dev> <303823.rc1564783725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303823#discussion_r1564801969
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kittysay/package.nix b/pkgs/by-name/ki/kittysay/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +      rev = "v${version}";
> +      sha256 = "sha256-eOcHrEvU3nBKFokwE8CyDOUYoBA1+gBlnl7VRUuoFfE=";
> +    };
> +
> +    cargoHash = "sha256-dVgPp5jY3ii8mO/HLTDESQzQyZXzqut8Bjm2KfWD0+U=";
> +
> +    meta = {
> +      description = "cowsay, but with a cute kitty :3";

seems to be in lowercase on wikipedia too. I'll revert this change.
