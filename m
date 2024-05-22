From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.drbd: 9.2.8 -> 9.2.9
Date: Wed, 22 May 2024 09:18:56 +0000
Message-ID: <312011.rc1609604847@nixpkgs.nixlore.dev>
In-Reply-To: <312011.patch.43eff23151a0@nixpkgs.nixlore.dev>
References: <312011@nixpkgs.nixlore.dev> <312011.patch.43eff23151a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312011#discussion_r1609604847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/drbd-driver.nix b/nixos/tests/drbd-driver.nix
> @@ -0,0 +1,19 @@
> +import ./make-test-python.nix ({ lib, pkgs, ... }: {
> +  name = "drbd-driver";
> +  meta.maintainers = with pkgs.lib.maintainers; [ birkb ];

```suggestion
  meta.maintainers = with lib.maintainers; [ birkb ];
```
