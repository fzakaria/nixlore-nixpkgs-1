From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] archipelago: build from source
Date: Tue, 19 Nov 2024 16:55:29 +0000
Message-ID: <355563.rc1848725013@nixpkgs.nixlore.dev>
In-Reply-To: <355563.patch.c275db4a2eae@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev> <355563.patch.c275db4a2eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563#discussion_r1848725013
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/s2clientprotocol/default.nix b/pkgs/development/python-modules/s2clientprotocol/default.nix
> @@ -3,26 +3,29 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "s2clientprotocol";
> -  version = "3.19.1.58600.0";
> -  format = "setuptools";
> +  version = "5.0.13.92440.3";
> +  format = "wheel";

```suggestion
  pyproject = false;
```
