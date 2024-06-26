From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v2raya: add cliPackage option
Date: Wed, 26 Jun 2024 14:14:55 +0000
Message-ID: <319526.rc1654958919@nixpkgs.nixlore.dev>
In-Reply-To: <319526.patch.8ab5342f76af@nixpkgs.nixlore.dev>
References: <319526@nixpkgs.nixlore.dev> <319526.patch.8ab5342f76af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319526#discussion_r1654958919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
> @@ -6,11 +6,22 @@ with lib;
>    options = {
>      services.v2raya = {
>        enable = options.mkEnableOption "the v2rayA service";
> +
> +      cliPackage = mkOption {

```suggestion
      package = mkOption {
```
Please use mkPackageOption
