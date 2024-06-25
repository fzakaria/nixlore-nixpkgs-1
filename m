From: "id3v1669" <id3v1669@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder-gtk: 3.2.5 -> 3.7.6
Date: Tue, 25 Jun 2024 14:51:47 +0000
Message-ID: <318137.rc1652984866@nixpkgs.nixlore.dev>
In-Reply-To: <318137.rc1651532537@nixpkgs.nixlore.dev>
References: <318137@nixpkgs.nixlore.dev> <318137.rc1651532537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318137#discussion_r1652984866
X-GitHub-Login: id3v1669
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
> @@ -13,11 +13,11 @@
> [...]
>    pname = "gpu-screen-recorder-gtk";
> -  version = "3.2.5";
> +  version = "3.7.6";
>  
>    src = fetchurl {
> -    url = "https://dec05eba.com/snapshot/gpu-screen-recorder-gtk.git.r175.cfd18af.tar.gz";
> -    hash = "sha256-HhZe22Hm9yGoy5WoyuP2+Wj8E3nMs4uf96mzmP6CMqU=";
> +    url = "https://dec05eba.com/snapshot/gpu-screen-recorder-gtk.git.r277.cd777c1.tar.gz";

if you talk about fetchgit, there are two problems:
1) this link is not recognized as repo(both nix error and `git clone` command)
2) in `refs/tags` there are no tags and we would still rely on commits
ps. maybe I'm missing something, but task for now is just to bump version to match `gpu-screen-recorder` in nix repos
