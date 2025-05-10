From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkclean: 0.8.10 -> 0.9.0
Date: Sat, 10 May 2025 14:15:45 +0000
Message-ID: <405439.rc2083203583@nixpkgs.nixlore.dev>
In-Reply-To: <405439.patch.41e7eec01c52@nixpkgs.nixlore.dev>
References: <405439@nixpkgs.nixlore.dev> <405439.patch.41e7eec01c52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405439#discussion_r2083203583
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkclean/package.nix b/pkgs/by-name/mk/mkclean/package.nix
> @@ -1,45 +1,35 @@
> [...]
>      homepage = "https://www.matroska.org";
> -    license = licenses.bsdOriginal;
> -    maintainers = with maintainers; [ cawilliamson ];
> +    license = lib.licenses.bsdOriginal;
> +    maintainers = with lib.maintainers; [ cawilliamson ];
>      platforms = [
>        "i686-linux"
>        "x86_64-linux"

I don't understand why this was ever set - it builds fine for me on aarch64-linux and the source has notes on building on osx.
