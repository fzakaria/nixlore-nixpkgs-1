From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_apple-sdk.privateFrameworksHook:_drop;_apple-sd?= =?utf-8?q?k:_don=E2=80=99t_bundle_various_bintools?=
Date: Mon, 27 Jan 2025 12:24:22 +0000
Message-ID: <377168.rc1930444825@nixpkgs.nixlore.dev>
In-Reply-To: <377168.patch.0222e50e93aa@nixpkgs.nixlore.dev>
References: <377168@nixpkgs.nixlore.dev> <377168.patch.0222e50e93aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377168#discussion_r1930444825
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/meson.build.in
> @@ -8,7 +8,6 @@ project('diskdev_cmds', 'c', 'objc', version : '@version@')
>  # Dependencies
>  cc = meson.get_compiler('c')
>  
> -apfs = dependency('appleframeworks', modules : 'APFS')

Why is the APFS framework being removed?
