From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfs_undelete: new at 2023-04-12
Date: Fri, 19 Jan 2024 01:16:22 +0000
Message-ID: <281881.rc1458168784@nixpkgs.nixlore.dev>
In-Reply-To: <281881@nixpkgs.nixlore.dev>
References: <281881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281881#discussion_r1458168784
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfs_undelete/package.nix b/pkgs/by-name/xf/xfs_undelete/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +, makeWrapper
> +, coreutils
> +, tcl-8_6
> +, tcllib
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "xfs_undelete";

While there's nothing in the way of having derivations named with underscore, the package attribute name unfortunately has some conventions. I think you'll have to rename the directory to `xfs-undelete`, and redo the commit message as well. This `pname` should stay the same AFAIK.
