From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.rns: 0.8.6 -> 0.8.7, python312Packages.nomadnet: 0.5.4 -> 0.5.5
Date: Thu, 12 Dec 2024 08:36:17 +0000
Message-ID: <363954.rc1881599505@nixpkgs.nixlore.dev>
In-Reply-To: <363954.patch.c9bd8da9d2bd@nixpkgs.nixlore.dev>
References: <363954@nixpkgs.nixlore.dev> <363954.patch.c9bd8da9d2bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363954#discussion_r1881599505
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nomadnet/default.nix b/pkgs/development/python-modules/nomadnet/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "nomadnet";
> -  version = "0.5.4";
> +  version = "0.5.5";

```suggestion
  version = "0.5.6";
```
