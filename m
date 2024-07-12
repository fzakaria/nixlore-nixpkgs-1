From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guymager: init at 0.8.13
Date: Fri, 12 Jul 2024 20:24:52 +0000
Message-ID: <278529.rc1676426761@nixpkgs.nixlore.dev>
In-Reply-To: <278529.rc1675042829@nixpkgs.nixlore.dev>
References: <278529@nixpkgs.nixlore.dev> <278529.rc1675042829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278529#discussion_r1676426761
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guymager/package.nix b/pkgs/by-name/gu/guymager/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +, stdenv
> +, fetchurl
> +, libsForQt5
> +, dpkg
> +, parted
> +, udev
> +, libewf-legacy
> +, libbfio

@D3vil0p3r you should already have a local clone of nixpkgs if you're creating PRs, as rebasing is often necessary.
Ensure you _do not_ use a shallow or treeless clone; use a blobless clone if you need to save time (`--filter=blob:none`)

For rebasing itself, I would use `git rebase -i` as you can see in advance what commits will get picked and adjust the list as needed
