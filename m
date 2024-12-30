From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_spotube:_3.8.3_=E2=86=92_3.9.0_|_add_aarch64-li?= =?utf-8?q?nux_support.?=
Date: Mon, 30 Dec 2024 20:22:41 +0000
Message-ID: <368631.rc1899773779@nixpkgs.nixlore.dev>
In-Reply-To: <368631.patch.58d41c40081a@nixpkgs.nixlore.dev>
References: <368631@nixpkgs.nixlore.dev> <368631.patch.58d41c40081a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368631#discussion_r1899773779
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
> @@ -1,63 +1,66 @@
> [...]
>    mpv-unwrapped,
> -  xdg-user-dirs,
> +  stdenv,
> +  undmg,
>    webkitgtk_4_1,
> +  wrapGAppsHook3,
> +  xdg-user-dirs,
>  }:

I don't personally like alphabetical ordering. My own policy is this: `lib`, `stdenv`, and group the rest into categories. Those categories are then sorted alphabetically.
Could you undo this change?

In general, when making PRs, I try to change as few things as possible, so it's easier to review.
