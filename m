From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_devpi-server:_add_py_as_runtime_dep,_post-insta?= =?utf-8?q?l_test_to_ensure_execu=E2=80=A6?=
Date: Sun, 04 Feb 2024 04:51:29 +0000
Message-ID: <286205.rc1477177976@nixpkgs.nixlore.dev>
In-Reply-To: <286205.rc1477174123@nixpkgs.nixlore.dev>
References: <286205@nixpkgs.nixlore.dev> <286205.rc1477174123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286205#discussion_r1477177976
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

ofborg automatically runs passthu tests for all attributes that it picks via commit message ( in this case `devpi-server` )

so for this PR ofborg will run `devpi-server.passthu.tests`, after it finishes eval
