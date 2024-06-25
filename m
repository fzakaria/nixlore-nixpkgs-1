From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.listparser: init at 0.20
Date: Tue, 25 Jun 2024 09:03:58 +0000
Message-ID: <322192.rc1652312840@nixpkgs.nixlore.dev>
In-Reply-To: <322192.patch.7fe5b6c0a7a9@nixpkgs.nixlore.dev>
References: <322192@nixpkgs.nixlore.dev> <322192.patch.7fe5b6c0a7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322192#discussion_r1652312840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6943,6 +6943,8 @@ self: super: with self; {
>      python3 = python;
>    });
>  
> +  listparser = toPythonModule (callPackage ../development/python-modules/listparser { });

```suggestion
  listparser = callPackage ../development/python-modules/listparser { };
```
