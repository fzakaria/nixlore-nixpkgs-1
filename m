From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.xlwt: Remove nose dependency
Date: Fri, 26 Jul 2024 20:16:59 +0000
Message-ID: <330217.rc1693564705@nixpkgs.nixlore.dev>
In-Reply-To: <330217.patch.b8954a889c2f@nixpkgs.nixlore.dev>
References: <330217@nixpkgs.nixlore.dev> <330217.patch.b8954a889c2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330217#discussion_r1693564705
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xlwt/default.nix b/pkgs/development/python-modules/xlwt/default.nix
> @@ -1,49 +1,41 @@
> [...]
> +  six,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage {
>    pname = "xlwt";
> -  version = "1.3.0";
> +  version = "unstable-2018-09-16";

```suggestion
  version = "1.3.0-unstable-2018-09-16";
```

(Not sure if this is documented in the manual yet but we agreed to include the previous release version in `unstable` versions, or `0-unstable-…` if there is none.)
