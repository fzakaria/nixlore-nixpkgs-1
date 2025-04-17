From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph -> geph5 : 4.99.16 -> 0.2.61
Date: Thu, 17 Apr 2025 01:39:58 +0000
Message-ID: <398813.rc2048055180@nixpkgs.nixlore.dev>
In-Reply-To: <398813.rc2047190212@nixpkgs.nixlore.dev>
References: <398813@nixpkgs.nixlore.dev> <398813.rc2047190212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398813#discussion_r2048055180
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph5/default.nix b/pkgs/applications/networking/geph5/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    wayland
> +  ];
> +
> +  cargoBuildFlags = [
> +    "--package"
> +    "geph5-client"
> +  ];
> +  doCheck = false;

https://gitlab.archlinux.org/archlinux/packaging/packages/nix-busybox/-/issues/2

Sorry for the problem, as I'm testing on Arch, and the testing part uses ar, which under Arch will report errors due to nix-busybox issues.
It's still a strange feeling to run into distro-specific issues on a tool that is dedicated to reproducibility.
