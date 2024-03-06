From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipse: init at 0.0.6
Date: Wed, 06 Mar 2024 10:39:06 +0000
Message-ID: <293722.rc1514237175@nixpkgs.nixlore.dev>
In-Reply-To: <293722.patch.9e570d09eb38@nixpkgs.nixlore.dev>
References: <293722@nixpkgs.nixlore.dev> <293722.patch.9e570d09eb38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293722#discussion_r1514237175
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clipse/package.nix b/pkgs/by-name/cl/clipse/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  vendorHash = "sha256-GIUEx4h3xvLySjBAQKajby2cdH8ioHkv8aPskHN0V+w=";
> +
> +  meta = with lib; {
> +    description = "A useful clipboard manager TUI for Unix.";
> +    homepage = "https://github.com/savedra1/clipse";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ "savedra1" ];

Please add yourself to [`maintainers/maintainers-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) in a separate commit on this PR; see [example PR](https://github.com/NixOS/nixpkgs/pull/273272/commits/0feca8a9559ca4c9372e3a7c2f1c77898e077595) and [Commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) :
> When adding yourself as maintainer in the same pull request, make a separate commit with the message maintainers: add <handle>. Add the commit before those making changes to the package or module. See [Nixpkgs Maintainers](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) for details.
