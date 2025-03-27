From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pqiv: include darwin in platform list
Date: Thu, 27 Mar 2025 00:43:26 +0000
Message-ID: <393197.rc2015184663@nixpkgs.nixlore.dev>
In-Reply-To: <393197.patch.5ff2f697e074@nixpkgs.nixlore.dev>
References: <393197@nixpkgs.nixlore.dev> <393197.patch.5ff2f697e074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393197#discussion_r2015184663
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pq/pqiv/package.nix b/pkgs/by-name/pq/pqiv/package.nix
> @@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://www.pberndt.com/Programme/Linux/pqiv";
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ donovanglover ];
> -    platforms = platforms.linux;
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.unix;
```
Covers `linux` and `darwin`
