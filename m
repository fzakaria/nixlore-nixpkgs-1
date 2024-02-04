From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_devpi-server:_add_py_as_runtime_dep,_post-insta?= =?utf-8?q?l_test_to_ensure_execu=E2=80=A6?=
Date: Sun, 04 Feb 2024 05:19:18 +0000
Message-ID: <286205.rc1477180326@nixpkgs.nixlore.dev>
In-Reply-To: <286205.rc1477174123@nixpkgs.nixlore.dev>
References: <286205@nixpkgs.nixlore.dev> <286205.rc1477174123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286205#discussion_r1477180326
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devpi-server/default.nix b/pkgs/development/tools/devpi-server/default.nix
> @@ -103,6 +104,10 @@ buildPythonApplication rec {
>      "devpi_server"
>    ];
>  
> +  postInstall = ''

![image](https://github.com/NixOS/nixpkgs/assets/12160/5447e85e-7cf5-4249-9e04-e958a02d505e)
