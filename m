From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linuxPackages.drbd: 9.2.8 -> 9.2.9
Date: Tue, 14 May 2024 21:46:57 +0000
Message-ID: <309022.rc1600689114@nixpkgs.nixlore.dev>
In-Reply-To: <309022.patch.ff8f1683c330@nixpkgs.nixlore.dev>
References: <309022@nixpkgs.nixlore.dev> <309022.patch.ff8f1683c330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309022#discussion_r1600689114
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/drbd-driver.nix b/nixos/tests/drbd-driver.nix
> @@ -0,0 +1,19 @@
> +import ./make-test-python.nix ({ lib, pkgs, ... }: {
> +  name = "drbd-driver";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ birkb ];
> +  };

```suggestion
  meta.maintainers = with pkgs.lib.maintainers; [ birkb ];
```
