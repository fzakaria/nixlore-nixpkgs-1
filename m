From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] home-assistant: 2024.1.2 -> 2024.1.3
Date: Tue, 16 Jan 2024 23:36:15 +0000
Message-ID: <280587.rc1454204665@nixpkgs.nixlore.dev>
In-Reply-To: <280587.patch.bdcc187afa74@nixpkgs.nixlore.dev>
References: <280587@nixpkgs.nixlore.dev> <280587.patch.bdcc187afa74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280587#discussion_r1454204665
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xiaomi-ble/default.nix b/pkgs/development/python-modules/xiaomi-ble/default.nix
> @@ -31,11 +32,15 @@ buildPythonPackage rec {
>    postPatch = ''
>      substituteInPlace pyproject.toml \
>        --replace " --cov=xiaomi_ble --cov-report=term-missing:skip-covered" "" \

```suggestion
      --replace " --cov=xiaomi_ble --cov-report=term-missing:skip-covered" ""
```
