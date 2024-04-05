From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lwk: init at 0.3.0
Date: Fri, 05 Apr 2024 12:03:35 +0000
Message-ID: <292522.rc1553506886@nixpkgs.nixlore.dev>
In-Reply-To: <292522.patch.2b3750792b2e@nixpkgs.nixlore.dev>
References: <292522@nixpkgs.nixlore.dev> <292522.patch.2b3750792b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292522#discussion_r1553506886
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lw/lwk/package.nix b/pkgs/by-name/lw/lwk/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  doCheck = false;
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ udev ];
> +
> +  meta = with lib; {
> +    description = "Liquid Wallet Kit is a CLI program for Liquid descriptor wallets";

```suggestion
    description = "A CLI program for Liquid descriptor wallets";
```
