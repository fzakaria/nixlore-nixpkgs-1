From: "gaykitty" <gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-laptop-kmod: init at unstable-2023-12-03
Date: Thu, 14 Dec 2023 15:42:01 +0000
Message-ID: <272121.rc1426894969@nixpkgs.nixlore.dev>
In-Reply-To: <272121.rc1426877936@nixpkgs.nixlore.dev>
References: <272121@nixpkgs.nixlore.dev> <272121.rc1426877936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272121#discussion_r1426894969
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/framework-laptop-kmod/default.nix b/pkgs/os-specific/linux/framework-laptop-kmod/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, kernel
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "framework-laptop-kmod";
> +  version = "unstable-2023-12-03";
> +
> +  src = builtins.fetchGit {

Thx
