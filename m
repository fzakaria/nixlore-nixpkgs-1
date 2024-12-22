From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ustreamer: init; ustreamer: 6.12 -> 6.18
Date: Sun, 22 Dec 2024 20:17:24 +0000
Message-ID: <367415.rc1895045508@nixpkgs.nixlore.dev>
In-Reply-To: <367415.patch.0b1de2b532c9@nixpkgs.nixlore.dev>
References: <367415@nixpkgs.nixlore.dev> <367415.patch.0b1de2b532c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367415#discussion_r1895045508
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/ustreamer/package.nix b/pkgs/by-name/us/ustreamer/package.nix
> @@ -34,6 +37,9 @@ stdenv.mkDerivation rec {
>        libjpeg
>        libdrm
>      ]
> +    ++ lib.optionals withJanus [

```suggestion
    ++ lib.optionals withSystemd [
```
