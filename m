From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Fri, 02 May 2025 17:50:01 +0000
Message-ID: <386514.rc2071955693@nixpkgs.nixlore.dev>
In-Reply-To: <386514.patch.18d1ff10539d@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev> <386514.patch.18d1ff10539d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#discussion_r2071955693
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibmm/2.68.nix b/pkgs/development/libraries/glibmm/2.68.nix
> @@ -14,7 +14,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "glibmm";
> -  version = "2.82.0";
> +  version = "2.84.0";

filename and top-level attribute are now wildly out of step here (`glibmm_2_68`, is actually now 2.84.0)
