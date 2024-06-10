From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notary: 0.6.1 -> 0.6.1-unstable-2024-04-16
Date: Mon, 10 Jun 2024 07:07:12 +0000
Message-ID: <318718.rc1632686314@nixpkgs.nixlore.dev>
In-Reply-To: <318718.patch.1b6089e945d6@nixpkgs.nixlore.dev>
References: <318718@nixpkgs.nixlore.dev> <318718.patch.1b6089e945d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318718#discussion_r1632686314
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notary/package.nix b/pkgs/by-name/no/notary/package.nix
> @@ -58,9 +41,9 @@ buildGoPackage rec {
> [...]
>        integrity of the received content.
>      '';
> -    license = licenses.asl20;
> +    license = lib.licenses.asl20;
>      homepage = "https://github.com/theupdateframework/notary";
> -    maintainers = with maintainers; [ vdemeester ];
> -    platforms = platforms.unix;
> +    maintainers = [ lib.maintainers/vdemeester ];

```suggestion
    maintainers = [ lib.maintainers.vdemeester ];
```
