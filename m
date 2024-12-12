From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.rns: 0.8.6 -> 0.8.7, python312Packages.nomadnet: 0.5.4 -> 0.5.5
Date: Thu, 12 Dec 2024 08:40:35 +0000
Message-ID: <363954.rc1881607689@nixpkgs.nixlore.dev>
In-Reply-To: <363954.patch.b82072b55276@nixpkgs.nixlore.dev>
References: <363954@nixpkgs.nixlore.dev> <363954.patch.b82072b55276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363954#discussion_r1881607689
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rns/default.nix b/pkgs/development/python-modules/rns/default.nix
> @@ -22,7 +22,7 @@ buildPythonPackage rec {
>      owner = "markqvist";
>      repo = "Reticulum";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-LvtiK/j6EuXqBOj04x6aWoLOfhukFQxVsEzT/SWvcHU=";
> +    hash = "sha256-QDX+pOzn4o3gNL16e/26VYQAROChxAT5eEFcsokg7uc=";

```suggestion
    hash = "sha256-Vsh5C0IlOz8/Jw0ya1bOGsNiBQTXJwTWUBcDFs5Zp+0=";
```
