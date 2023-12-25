From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_29: init at 1.29.0
Date: Mon, 25 Dec 2023 13:19:23 +0000
Message-ID: <276067.rc1436089111@nixpkgs.nixlore.dev>
In-Reply-To: <276067.rc1436084975@nixpkgs.nixlore.dev>
References: <276067@nixpkgs.nixlore.dev> <276067.rc1436084975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276067#discussion_r1436089111
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33015,7 +33015,7 @@ with pkgs;
>    };
>    inherit (callPackage ../applications/networking/cluster/k3s {
>      buildGoModule = buildGo120Module;
> -  }) k3s_1_26 k3s_1_27 k3s_1_28;
> +  }) k3s_1_26 k3s_1_27 k3s_1_28 k3s_1_29;

Well, fun. It built fine with 1.20 as well it seems. Will take a look this week to address it if no one else jumps on it.
