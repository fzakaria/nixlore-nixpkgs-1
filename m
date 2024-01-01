From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyprprop: init at 1.0-20230314
Date: Mon, 01 Jan 2024 19:37:27 +0000
Message-ID: <278114.rc1439075755@nixpkgs.nixlore.dev>
In-Reply-To: <278114.r1799854526@nixpkgs.nixlore.dev>
References: <278114@nixpkgs.nixlore.dev> <278114.r1799854526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278114#discussion_r1439075755
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4891,6 +4891,10 @@ with pkgs;
>  
>    wlprop = callPackage ../tools/wayland/wlprop { };
>  
> +  hyprevents = callPackage ../tools/wayland/hyprevents { };
> +
> +  hyprprop = callPackage ../tools/wayland/hyprprop { };
> +

Use the new [`pkgs/by-name`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name) format so you don't have to edit this file
