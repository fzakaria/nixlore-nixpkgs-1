From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytr: init at 0.1.9-unstable-2024-04-01
Date: Sun, 05 May 2024 19:24:50 +0000
Message-ID: <309342.rc1590393971@nixpkgs.nixlore.dev>
In-Reply-To: <309342.patch.cb24fd26dd1d@nixpkgs.nixlore.dev>
References: <309342@nixpkgs.nixlore.dev> <309342.patch.cb24fd26dd1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309342#discussion_r1590393971
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pytr/package.nix b/pkgs/by-name/py/pytr/package.nix
> @@ -0,0 +1,36 @@
> +{ lib
> +, python3

```suggestion
, python3Packages
```
