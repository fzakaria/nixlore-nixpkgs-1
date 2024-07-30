From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python312Packages.python-etcd:_0.4.5_->_0.5.0-u?= =?utf-8?q?nstable-2023-10-31;_dr=E2=80=A6?=
Date: Tue, 30 Jul 2024 13:13:17 +0000
Message-ID: <330438.rc1696942551@nixpkgs.nixlore.dev>
In-Reply-To: <330438.rc1696931819@nixpkgs.nixlore.dev>
References: <330438@nixpkgs.nixlore.dev> <330438.rc1696931819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330438#discussion_r1696942551
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-etcd/default.nix b/pkgs/development/python-modules/python-etcd/default.nix
> @@ -1,41 +1,48 @@
> [...]
> +    pytestCheckHook
> +    etcd_3_4
> +    mock
> +    pyopenssl
> +  ];
>  
> -  # Some issues with etcd not in path even though most tests passed
> -  doCheck = false;

I couldn't get etcd `3.5` to work sadly
