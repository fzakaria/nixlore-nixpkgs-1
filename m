From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-new-workspace: init at 0.1.5
Date: Fri, 24 Nov 2023 16:47:09 +0000
Message-ID: <269510.rc1404532908@nixpkgs.nixlore.dev>
In-Reply-To: <269510.rc1404499205@nixpkgs.nixlore.dev>
References: <269510@nixpkgs.nixlore.dev> <269510.rc1404499205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269510#discussion_r1404532908
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4797,6 +4797,8 @@ with pkgs;
>  
>    sov = callPackage ../tools/wayland/sov { };
>  
> +  sway-new-workspace = callPackage ../tools/wayland/sway-new-workspace { };
> +

Argh, I forgot about the RFC 140. Thanks!
