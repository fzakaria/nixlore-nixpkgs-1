From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitkraken: 9.9.2 -> 9.10.0
Date: Tue, 05 Dec 2023 05:08:27 +0000
Message-ID: <272139.rc1414886527@nixpkgs.nixlore.dev>
In-Reply-To: <272139.patch.84bb50caec7b@nixpkgs.nixlore.dev>
References: <272139@nixpkgs.nixlore.dev> <272139.patch.84bb50caec7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272139#discussion_r1414886527
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
> @@ -10,24 +10,24 @@ with lib;
> [...]
> -      sha256 = "sha256-ble0n+giM8xmuSewBVdj+RuT2093rW0taNzsyQLO92I=";
> +      sha256 = "sha256-npc+dwHH0tlVKkAZxmGwpoiHXeDn0VHkivqbwoJsI7M=";
>      };
>  
>      aarch64-darwin = fetchzip {
>        url = "https://release.axocdn.com/darwin-arm64/GitKraken-v${version}.zip";
> -      sha256 = "sha256-QYhYzjqbCO0/pRDK7c5jYifj+/UY7SLpRqQUQ3LBFkE=";
> +      sha256 = "sha256-fszsGdNKcVgKdv97gBBf+fSODzjKbOBB4MyCvWzm3CA=";

```suggestion
      hash = "sha256-fszsGdNKcVgKdv97gBBf+fSODzjKbOBB4MyCvWzm3CA=";
```
