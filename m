From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.taichi: init at 1.7.3
Date: Sat, 04 Jan 2025 15:42:44 +0000
Message-ID: <370780.rc1903116746@nixpkgs.nixlore.dev>
In-Reply-To: <370780.patch.f6d0682f2fdf@nixpkgs.nixlore.dev>
References: <370780@nixpkgs.nixlore.dev> <370780.patch.f6d0682f2fdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370780#discussion_r1903116746
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/taichi/default.nix b/pkgs/development/python-modules/taichi/default.nix
> @@ -0,0 +1,250 @@
> [...]
> +  rocmSupport ? config.rocmSupport,
> +  stdenv,
> +  enableMetal ? stdenv.isDarwin,
> +  enableOpenGL ? stdenv.isLinux,
> +  enableVulkan ? stdenv.isLinux,
> +}:
> +
> +let

use rec instead
