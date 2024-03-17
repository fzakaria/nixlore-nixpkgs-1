From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uni-sync: init at 0.2.0, nixos/uni-sync: init
Date: Sun, 17 Mar 2024 23:09:16 +0000
Message-ID: <295236.rc1527637440@nixpkgs.nixlore.dev>
In-Reply-To: <295236.patch.a89f27b44880@nixpkgs.nixlore.dev>
References: <295236@nixpkgs.nixlore.dev> <295236.patch.a89f27b44880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295236#discussion_r1527637440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/uni-sync/package.nix b/pkgs/by-name/un/uni-sync/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  cargoHash = "sha256-DdmjP0h15cXkHJZxvOcINgoZ/EhTgu/7iYb+bgsIXxU=";
> +
> +  meta = with lib; {
> +    description = "A synchronization tool for Lian Li Uni Controllers";
> +    homepage = "https://github.com/EightB1ts/uni-sync";
> +    license = licenses.mit;
> +    platforms = platforms.all;

```suggestion
```
the default is already unix which is probably more correct
