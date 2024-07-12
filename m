From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guymager: init at 0.8.13
Date: Fri, 12 Jul 2024 20:41:48 +0000
Message-ID: <278529.rc1676440468@nixpkgs.nixlore.dev>
In-Reply-To: <278529.rc1675042829@nixpkgs.nixlore.dev>
References: <278529@nixpkgs.nixlore.dev> <278529.rc1675042829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278529#discussion_r1676440468
X-GitHub-Login: D3vil0p3r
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

So, if I understood well, I should blobless clone the nixpkgs repo of my `patch-9`:
```
git clone https://github.com/D3vil0p3r/nixpkgs -b patch-9 --filter=blob:none
cd nixpkgs
git rebase -i
```
but I get only `noop`. Should I do additional things? Sorry for wasting your time guys.
