From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-audio-idle-inhibit: init at unstable-2023-08-09
Date: Mon, 06 Nov 2023 08:30:09 +0000
Message-ID: <265755.rc1382926812@nixpkgs.nixlore.dev>
In-Reply-To: <265755.r1714505978@nixpkgs.nixlore.dev>
References: <265755@nixpkgs.nixlore.dev> <265755.r1714505978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265755#discussion_r1382926812
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4789,6 +4789,8 @@ with pkgs;
>  
>    sov = callPackage ../tools/wayland/sov { };
>  
> +  sway-audio-idle-inhibit = callPackage ../tools/wayland/sway-audio-idle-inhibit { };
> +

Using `pkgs/by-name` is now recommended https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
