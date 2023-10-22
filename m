From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nwjs: 0.54.1 -> 0.82.0
Date: Sun, 22 Oct 2023 07:11:10 +0000
Message-ID: <262424.rc1367850938@nixpkgs.nixlore.dev>
In-Reply-To: <262424.patch.b4c8a38c0fc6@nixpkgs.nixlore.dev>
References: <262424@nixpkgs.nixlore.dev> <262424.patch.b4c8a38c0fc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262424#discussion_r1367850938
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
> @@ -1,97 +1,133 @@
> [...]
> +, libdrm
>  , libnotify
> -, ffmpeg, libxcb, cups
> -, sqlite, udev
>  , libuuid
> +, libxcb
> +, libxkbcommon
> +, makeWrapper

```suggestion
```
