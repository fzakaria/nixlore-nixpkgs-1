From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pretalx: 2023.1.3 -> 2024.1.0
Date: Sat, 17 Feb 2024 23:25:19 +0000
Message-ID: <289623.rc1493470212@nixpkgs.nixlore.dev>
In-Reply-To: <289623.patch.6cf3c18d11cb@nixpkgs.nixlore.dev>
References: <289623@nixpkgs.nixlore.dev> <289623.patch.6cf3c18d11cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289623#discussion_r1493470212
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whitenoise/default.nix b/pkgs/development/python-modules/whitenoise/default.nix
> @@ -11,18 +11,18 @@
>  
>  buildPythonPackage rec {
>    pname = "whitenoise";
> -  version = "6.5.0";
> +  version = "6.6.0";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
