From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] museum: init at photos-v0.9.5
Date: Sun, 22 Sep 2024 02:39:12 +0000
Message-ID: <325659.rc1769698495@nixpkgs.nixlore.dev>
In-Reply-To: <325659.patch.dd148685d0b6@nixpkgs.nixlore.dev>
References: <325659@nixpkgs.nixlore.dev> <325659.patch.dd148685d0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325659#discussion_r1769698495
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/museum/package.nix b/pkgs/by-name/mu/museum/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +, pkg-config
> +, libsodium
> +, buildGoModule
> +}:
> +
> +buildGoModule rec {
> +
> +  version = "photos-v0.9.5";

```suggestion
  version = "0.9.5";
```
