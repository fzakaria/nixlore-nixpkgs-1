From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_mpvScripts.mpv-webm:_unstable-2023-02-23_?= =?utf-8?q?=E2=86=92_2023-11-18?=
Date: Thu, 30 Nov 2023 19:23:11 +0000
Message-ID: <270920.rc1411164568@nixpkgs.nixlore.dev>
In-Reply-To: <270920.patch.f171058dcc57@nixpkgs.nixlore.dev>
References: <270920@nixpkgs.nixlore.dev> <270920.patch.f171058dcc57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270920#discussion_r1411164568
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-webm.nix b/pkgs/applications/video/mpv/scripts/mpv-webm.nix
> @@ -1,30 +1,27 @@
>  { lib
> -, stdenvNoCC
> +, buildLua
>  , fetchFromGitHub
>  , luaPackages

```suggestion
, luaPackages
, nix-update-script
```
