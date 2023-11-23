From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Thu, 23 Nov 2023 13:41:07 +0000
Message-ID: <269358.rc1403404704@nixpkgs.nixlore.dev>
In-Reply-To: <269358.rc1402901706@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev> <269358.rc1402901706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#discussion_r1403404704
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linien-server/package.nix b/pkgs/by-name/li/linien-server/package.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, python3
> +, linien-common
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

Running now with:
```
./result/bin/linien-server --fake
```
https://github.com/linien-org/linien/wiki/Development#optional-install-fake-server
