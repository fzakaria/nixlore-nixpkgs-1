From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.icalendar: 5.0.10 -> 5.0.12
Date: Mon, 25 Mar 2024 00:03:31 +0000
Message-ID: <298770.rc1536943625@nixpkgs.nixlore.dev>
In-Reply-To: <298770.patch.f72e49025e54@nixpkgs.nixlore.dev>
References: <298770@nixpkgs.nixlore.dev> <298770.patch.f72e49025e54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298770#discussion_r1536943625
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icalendar/default.nix b/pkgs/development/python-modules/icalendar/default.nix
> @@ -10,15 +10,15 @@
>  }:
>  
>  buildPythonPackage rec {
> -  version = "5.0.10";
> +  version = "5.0.12";
>    pname = "icalendar";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
and add `setuptools` to `build-system`
