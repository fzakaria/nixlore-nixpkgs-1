From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bombsquad: init at 1.7.33
Date: Sat, 02 Mar 2024 18:06:01 +0000
Message-ID: <292694.rc1510014364@nixpkgs.nixlore.dev>
In-Reply-To: <292694.rc1509966717@nixpkgs.nixlore.dev>
References: <292694@nixpkgs.nixlore.dev> <292694.rc1509966717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292694#discussion_r1510014364
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
> @@ -0,0 +1,96 @@
> +{
> +  stdenv,

[A code formatter for Nix](https://github.com/kamadorueda/alejandra).

One of its idiosyncrasies is to end each line of argset with `,`.
It is very ugly and goes against the cleaner typical style of Nixpkgs: 

```nix
{ lib
, arg1
, arg2
, arg3
}:
```
