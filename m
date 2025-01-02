From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: init at 4.8.2.3; nixos/programs/amnezia-vpn: init
Date: Thu, 02 Jan 2025 22:33:16 +0000
Message-ID: <367972.rc1901318924@nixpkgs.nixlore.dev>
In-Reply-To: <367972.patch.28d233678536@nixpkgs.nixlore.dev>
References: <367972@nixpkgs.nixlore.dev> <367972.patch.28d233678536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367972#discussion_r1901318924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +    kdePackages.qtsvg
> +    kdePackages.qt5compat
> +  ];
> +
> +  qtWrapperArgs = [
> +    ''--prefix PATH : ${
> +      lib.makeBinPath [
> +        busybox

Why busybox and note coreutils?
