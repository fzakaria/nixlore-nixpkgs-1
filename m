From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phase: init at 1.18.6
Date: Fri, 22 Nov 2024 08:18:29 +0000
Message-ID: <357946.rc1853460158@nixpkgs.nixlore.dev>
In-Reply-To: <357946.r2453595579@nixpkgs.nixlore.dev>
References: <357946@nixpkgs.nixlore.dev> <357946.r2453595579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357946#discussion_r1853460158
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/phase/README.md b/pkgs/development/tools/phase/README.md
> @@ -0,0 +1,31 @@
> [...]
> +```
> +
> +3. Test basic functionality:
> +
> +```bash
> +nix-shell
> +phase --version
> +```

This really is not necessary. Also, the usual way to run an update script is by `nix-shell maintainers/scripts/update.nix --argstr package <attrpath>`
