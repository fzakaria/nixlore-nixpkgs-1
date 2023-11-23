From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Thu, 23 Nov 2023 04:17:41 +0000
Message-ID: <269358.rc1402901706@nixpkgs.nixlore.dev>
In-Reply-To: <269358.r1745680999@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev> <269358.r1745680999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#discussion_r1402901706
X-GitHub-Login: kirillrdy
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

./result/bin/linien-server
```
  File "/nix/store/38aa8gm3nyssciinn10x9ym6c5gmmw4c-linien-server-0.8.0/lib/python3.11/site-packages/linien_server/registers.py", line 52, in __init__
    from linien_server.acquisition import AcquisitionService
  File "/nix/store/38aa8gm3nyssciinn10x9ym6c5gmmw4c-linien-server-0.8.0/lib/python3.11/site-packages/linien_server/acquisition.py", line 32, in <module>
    from pyrp3.board import RedPitaya  # type: ignore
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named 'pyrp3'
Saved parameters to  /home/kirillvr/.local/share/linien/linien_parameters.json
```
