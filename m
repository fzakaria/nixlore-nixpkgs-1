From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpu-screen-recorder{,-gtk}: Update to unstable-2024-07-05 (+ systemd unit and capabilities)
Date: Fri, 12 Jul 2024 09:35:56 +0000
Message-ID: <324585.rc1675591460@nixpkgs.nixlore.dev>
In-Reply-To: <324585.patch.c1c9d38eba14@nixpkgs.nixlore.dev>
References: <324585@nixpkgs.nixlore.dev> <324585.patch.c1c9d38eba14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324585#discussion_r1675591460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
> @@ -1,51 +1,59 @@
> [...]
> -  version = "3.7.6";
> +  version = "unstable-2024-07-05";
>  
> -  src = fetchgit {
> -    url = "https://repo.dec05eba.com/gpu-screen-recorder-gtk";
> -    rev = "cd777c1506e20514df4b97345e480051cbaf9693";
> -    hash = "sha256-ZBYYsW75tq8TaZp0F4v7YIHKHk/DFBIGy3X781ho2oE=";
> +  # printf "r%s.%s\n" "$(git rev-list --count HEAD)" "$(git rev-parse --short HEAD)"

We should add a really short comment for what this is good for.
