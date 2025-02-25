From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud31: init at 31.0.0
Date: Tue, 25 Feb 2025 21:20:38 +0000
Message-ID: <385060.rc1970556875@nixpkgs.nixlore.dev>
In-Reply-To: <385060.patch.be4fd8fdf2c6@nixpkgs.nixlore.dev>
References: <385060@nixpkgs.nixlore.dev> <385060.patch.be4fd8fdf2c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385060#discussion_r1970556875
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -868,7 +868,8 @@ in {
>          ++ (optional (versionOlder cfg.package.version "27") (upgradeWarning 26 "23.11"))
>          ++ (optional (versionOlder cfg.package.version "28") (upgradeWarning 27 "24.05"))
>          ++ (optional (versionOlder cfg.package.version "29") (upgradeWarning 28 "24.11"))
> -        ++ (optional (versionOlder cfg.package.version "30") (upgradeWarning 29 "24.11"));
> +        ++ (optional (versionOlder cfg.package.version "30") (upgradeWarning 29 "24.11"))
> +        ++ (optional (versionOlder cfg.package.version "31") (upgradeWarning 30 "25.05"));

```suggestion
        ++ (optional (versionOlder cfg.package.version "31") (upgradeWarning 30 "25.05"))
        ;
```
would make future diffs prettier
