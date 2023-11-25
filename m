From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sat, 25 Nov 2023 09:12:40 +0000
Message-ID: <269551.rc1404813654@nixpkgs.nixlore.dev>
In-Reply-To: <269551.patch.bf6f0d3cf4e1@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.patch.bf6f0d3cf4e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1404813654
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-ld.nix b/nixos/modules/programs/nix-ld.nix
> @@ -57,5 +57,7 @@ in
>        NIX_LD = "/run/current-system/sw/share/nix-ld/lib/ld.so";
>        NIX_LD_LIBRARY_PATH = "/run/current-system/sw/share/nix-ld/lib";
>      };
> +
> +    environment.stub-ld = false;

```suggestion
    environment.stub-ld.enable = false;
```
