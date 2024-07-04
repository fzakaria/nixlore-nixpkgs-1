From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtl8821ce: unstable-2024-01-20 -> unstable-2024-03-26
Date: Thu, 04 Jul 2024 16:58:40 +0000
Message-ID: <312271.rc1665920336@nixpkgs.nixlore.dev>
In-Reply-To: <312271.rc1665916936@nixpkgs.nixlore.dev>
References: <312271@nixpkgs.nixlore.dev> <312271.rc1665916936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312271#discussion_r1665920336
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8821ce/default.nix b/pkgs/os-specific/linux/rtl8821ce/default.nix
> @@ -7,13 +7,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "rtl8821ce";
> -  version = "${kernel.version}-unstable-2024-01-20";
> +  version = "${kernel.version}-unstable-2024-03-26";

Nevermind, unstableGitUpdater may break the versioning scheme.
