From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2_pvgrub_image, grub: Refactor, add PVH support
Date: Sat, 26 Apr 2025 01:52:18 +0000
Message-ID: <374753.rc2061110645@nixpkgs.nixlore.dev>
In-Reply-To: <374753.patch.47881f96c7ef@nixpkgs.nixlore.dev>
References: <374753@nixpkgs.nixlore.dev> <374753.patch.47881f96c7ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374753#discussion_r2061110645
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2_pvhgrub_image/package.nix b/pkgs/by-name/gr/grub2_pvhgrub_image/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +          to the Dom0.
> +
> +          You will need `pkgs.grub2_xen` to build a customized PvGrub2 image.
> +          See [PvGrub2](https://wiki.xenproject.org/wiki/PvGrub2) for more
> +          explanations.
> +        '';
> +
> +    maintainers = lib.teams.xen.members;

```suggestion
    teams = [ lib.teams.xen ];
```
This has been so long without being merged that there's a new `meta` attribute we should be using. 🙃
