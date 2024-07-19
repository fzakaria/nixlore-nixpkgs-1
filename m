From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgit2: 1.7.2 -> 1.8.1; python312Packages.pygit2: 1.14.1 -> 1.15.0
Date: Fri, 19 Jul 2024 09:37:08 +0000
Message-ID: <317275.rc1684125453@nixpkgs.nixlore.dev>
In-Reply-To: <317275.patch.2cc76299592f@nixpkgs.nixlore.dev>
References: <317275@nixpkgs.nixlore.dev> <317275.patch.2cc76299592f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317275#discussion_r1684125453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgit2-glib/default.nix b/pkgs/development/libraries/libgit2-glib/default.nix
> @@ -26,6 +27,15 @@ stdenv.mkDerivation rec {
>      sha256 = "EzHa2oOPTh9ZGyZFnUQSajJd52LcPNJhU6Ma+9/hgZA=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      name = "support-libgit2-1.8.patch";
> +      # https://github.com/GNOME/libgit2-glib/pull/4
> +      url = "https://github.com/GNOME/libgit2-glib/commit/304a8c3fae1784d665e92c1ce2143c66d7ecf47f.patch?full_index=1";

https://gitlab.gnome.org/GNOME/libgit2-glib/-/merge_requests/40
