From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-smarttub: 0.0.37 -> 0.0.38
Date: Fri, 15 Nov 2024 20:06:47 +0000
Message-ID: <356227.rc1844406668@nixpkgs.nixlore.dev>
In-Reply-To: <356227.patch.0b7bc36915b0@nixpkgs.nixlore.dev>
References: <356227@nixpkgs.nixlore.dev> <356227.patch.0b7bc36915b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356227#discussion_r1844406668
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-smarttub/default.nix b/pkgs/development/python-modules/python-smarttub/default.nix
> @@ -14,7 +14,7 @@
>  
>  buildPythonPackage rec {
>    pname = "python-smarttub";
> -  version = "0.0.37";
> +  version = "0.0.38";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
