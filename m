From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder-gtk: 3.2.5 -> 3.7.6
Date: Mon, 24 Jun 2024 19:41:51 +0000
Message-ID: <318137.rc1651532537@nixpkgs.nixlore.dev>
In-Reply-To: <318137.patch.4b568ac22de4@nixpkgs.nixlore.dev>
References: <318137@nixpkgs.nixlore.dev> <318137.patch.4b568ac22de4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318137#discussion_r1651532537
X-GitHub-Login: JohnRTitor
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

Can we utilise this? https://git.dec05eba.com/gpu-screen-recorder-gtk
