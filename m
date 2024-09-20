From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.skyfield: 1.45 -> 1.49, fixed tests
Date: Fri, 20 Sep 2024 22:10:50 +0000
Message-ID: <343265.rc1769319409@nixpkgs.nixlore.dev>
In-Reply-To: <343265.patch.c1502f2434f0@nixpkgs.nixlore.dev>
References: <343265@nixpkgs.nixlore.dev> <343265.patch.c1502f2434f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343265#discussion_r1769319409
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/assay/default.nix b/pkgs/development/python-modules/assay/default.nix
> @@ -7,14 +7,14 @@
>  
>  buildPythonPackage rec {
>    pname = "assay";
> -  version = "unstable-2022-01-19";
> +  version = "unstable-2024-05-09";

```suggestion
  version = "0-unstable-2024-05-09";
```
