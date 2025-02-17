From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Mon, 17 Feb 2025 13:36:32 +0000
Message-ID: <371541.rc1958255495@nixpkgs.nixlore.dev>
In-Reply-To: <371541.patch.853f134e66bd@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.patch.853f134e66bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1958255495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanquery/default.nix b/pkgs/development/python-modules/beanquery/default.nix
> @@ -9,16 +9,27 @@
>    setuptools,
>    tatsu,
>  }:
> +let
> +  tatsu-lts = tatsu.overrideAttrs (oldAttrs: {

```suggestion
  tatsu-lts = tatsu.overrideAttrs (oldAttrs: {
    version = "5.13.1";
```
