From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_pop-wallpapers:_1.0.5_=E2=86=92_1.0.5-unstable-?= =?utf-8?q?2025-06-24?=
Date: Mon, 23 Jun 2025 07:14:03 +0000
Message-ID: <419142.rc2160884007@nixpkgs.nixlore.dev>
In-Reply-To: <419142.patch.74a55427badc@nixpkgs.nixlore.dev>
References: <419142@nixpkgs.nixlore.dev> <419142.patch.74a55427badc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419142#discussion_r2160884007
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pop-wallpapers/package.nix b/pkgs/by-name/po/pop-wallpapers/package.nix
> @@ -8,18 +8,26 @@
>  
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "pop-wallpapers";
> -  version = "1.0.5";
> +  version = "0-unstable-2021-08-16";

```suggestion
  version = "1.0.5-unstable-2021-08-16";
```
Tags aren't gone, don't remove the version
