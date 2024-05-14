From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ssh-mitm:_3.0.2_=E2=86=92_4.1.1?=
Date: Tue, 14 May 2024 07:39:17 +0000
Message-ID: <308093.rc1599530469@nixpkgs.nixlore.dev>
In-Reply-To: <308093.rc1599462812@nixpkgs.nixlore.dev>
References: <308093@nixpkgs.nixlore.dev> <308093.rc1599462812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308093#discussion_r1599530469
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ssh-mitm/default.nix b/pkgs/tools/security/ssh-mitm/default.nix
> @@ -1,55 +1,43 @@
> [...]
>      pytz
>      pyyaml
>      rich
> +    tkinter
>      setuptools
>      sshpubkeys
> -  ];
> +  ] ++ lib.optionals stdenv.darwin [ setuptools ];

ofborg will probably evaluate too but I don't think it does for darwin, I may be wrong however.
