From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frigate: 0.12.1 -> 0.13.1
Date: Mon, 05 Feb 2024 22:44:00 +0000
Message-ID: <286287.rc1479017262@nixpkgs.nixlore.dev>
In-Reply-To: <286287.patch.b6eaf6269aa8@nixpkgs.nixlore.dev>
References: <286287@nixpkgs.nixlore.dev> <286287.patch.b6eaf6269aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286287#discussion_r1479017262
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8431,6 +8433,8 @@ self: super: with self; {
>  
>    node-semver = callPackage ../development/python-modules/node-semver { };
>  
> +  norfair = callPackage ../development/python-modules/norfair { };
> +
>    noise = callPackage ../development/python-modules/noise { };
>  
>    noiseprotocol = callPackage ../development/python-modules/noiseprotocol { };

```suggestion
  noise = callPackage ../development/python-modules/noise { };

  noiseprotocol = callPackage ../development/python-modules/noiseprotocol { };

  norfair = callPackage ../development/python-modules/norfair { };
```
