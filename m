From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.networking: refactor and add NetworkManager support
Date: Sat, 02 Mar 2024 23:20:47 +0000
Message-ID: <292472.rc1510101303@nixpkgs.nixlore.dev>
In-Reply-To: <292472.patch.51cccffa951d@nixpkgs.nixlore.dev>
References: <292472@nixpkgs.nixlore.dev> <292472.patch.51cccffa951d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292472#discussion_r1510101303
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
> @@ -203,6 +204,9 @@ stdenv.mkDerivation rec {
>        attrPath = "networkmanager";
>        versionPolicy = "odd-unstable";
>      };
> +    tests ={

```suggestion
    tests = {
```
