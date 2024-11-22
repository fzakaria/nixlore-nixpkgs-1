From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymee: add regex dependency
Date: Fri, 22 Nov 2024 14:01:55 +0000
Message-ID: <355117.rc1853962077@nixpkgs.nixlore.dev>
In-Reply-To: <355117.patch.735045345824@nixpkgs.nixlore.dev>
References: <355117@nixpkgs.nixlore.dev> <355117.patch.735045345824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355117#discussion_r1853962077
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymee/default.nix b/pkgs/development/python-modules/pymee/default.nix
> @@ -19,6 +19,12 @@ buildPythonPackage rec {
>      hash = "sha256-VNKIA/1juhkn11nkW52htvE4daXJoySeEyevWbboUek=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace pymee/model.py \
> +      --replace "regex" "re"
> +  '';
> +

```suggestion
```
I suspect the formatter is not happy with two empty lines.
