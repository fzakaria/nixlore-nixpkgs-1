From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Thu, 23 Nov 2023 04:17:03 +0000
Message-ID: <269358.rc1402901473@nixpkgs.nixlore.dev>
In-Reply-To: <269358.patch.81e1f42ca5e6@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev> <269358.patch.81e1f42ca5e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#discussion_r1402901473
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linien-gui/package.nix b/pkgs/by-name/li/linien-gui/package.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, python3
> +, linien-common
> +, linien-client
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

doesn't start
```
Traceback (most recent call last):
  File "/nix/store/8kvb3hhw9hvpzmjkp4i873f9rv11kz50-linien-gui-0.8.0/bin/.linien-wrapped", line 6, in <module>
    from linien_gui.app import run_application
  File "/nix/store/8kvb3hhw9hvpzmjkp4i873f9rv11kz50-linien-gui-0.8.0/lib/python3.11/site-packages/linien_gui/app.py", line 23, in <module>
    from linien_client.connection import LinienClient
  File "/nix/store/4hwmg9xyvn9k7hr4ij66pva6pyc60425-linien-client-0.8.0/lib/python3.11/site-packages/linien_client/connection.py", line 27, in <module>
    from linien_common.config import DEFAULT_SERVER_PORT
  File "/nix/store/iyzbhv1ll28798y91f075zk41nniqdhr-linien-common-0.8.0/lib/python3.11/site-packages/linien_common/config.py", line 21, in <module>
    from appdirs import AppDirs
ModuleNotFoundError: No module named 'appdirs'
```
