From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkclean: 0.8.10 -> 0.9.0
Date: Sun, 11 May 2025 08:22:29 +0000
Message-ID: <405439.rc2083450248@nixpkgs.nixlore.dev>
In-Reply-To: <405439.rc2083203583@nixpkgs.nixlore.dev>
References: <405439@nixpkgs.nixlore.dev> <405439.rc2083203583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405439#discussion_r2083450248
X-GitHub-Login: drupol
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

I agree that a new PR should be open to fix this particular issue.
