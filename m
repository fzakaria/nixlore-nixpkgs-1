From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledfx: 2.0.92 -> 2.0.93
Date: Wed, 14 Feb 2024 00:34:02 +0000
Message-ID: <288543.rc1488754319@nixpkgs.nixlore.dev>
In-Reply-To: <288543.patch.46812072e8d7@nixpkgs.nixlore.dev>
References: <288543@nixpkgs.nixlore.dev> <288543.patch.46812072e8d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288543#discussion_r1488754319
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ledfx/default.nix b/pkgs/applications/audio/ledfx/default.nix
> @@ -5,12 +5,12 @@
>  
>  python3.pkgs.buildPythonPackage rec {
>    pname = "ledfx";
> -  version = "2.0.92";
> +  version = "2.0.93";
>    pyproject= true;

```suggestion
  pyproject = true;
```
