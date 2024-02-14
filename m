From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.slack-sdk: 3.26.2 -> 3.27.0
Date: Wed, 14 Feb 2024 00:27:39 +0000
Message-ID: <288560.rc1488750841@nixpkgs.nixlore.dev>
In-Reply-To: <288560.patch.eb20384d3f6b@nixpkgs.nixlore.dev>
References: <288560@nixpkgs.nixlore.dev> <288560.patch.eb20384d3f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288560#discussion_r1488750841
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slack-sdk/default.nix b/pkgs/development/python-modules/slack-sdk/default.nix
> @@ -20,7 +20,7 @@
>  
>  buildPythonPackage rec {
>    pname = "slack-sdk";
> -  version = "3.26.2";
> +  version = "3.27.0";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
