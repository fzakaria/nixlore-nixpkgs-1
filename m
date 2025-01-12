From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] satysfi: 0.0.10 -> 0.0.11
Date: Sun, 12 Jan 2025 03:57:45 +0000
Message-ID: <372315.rc1912362315@nixpkgs.nixlore.dev>
In-Reply-To: <372315.patch.4e5f21d4eaad@nixpkgs.nixlore.dev>
References: <372315@nixpkgs.nixlore.dev> <372315.patch.4e5f21d4eaad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372315#discussion_r1912362315
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satysfi/package.nix b/pkgs/by-name/sa/satysfi/package.nix
> @@ -82,13 +86,16 @@ ocamlPackages.buildDunePackage rec {
> [...]
>      changelog = "https://github.com/gfngfn/SATySFi/blob/v${version}/CHANGELOG.md";
> -    license = licenses.lgpl3Only;
> -    maintainers = [ maintainers.mt-caret ];
> -    platforms = platforms.all;
> +    license = lib.licenses.lgpl3Only;
> +    maintainers = with lib.maintainers; [
> +      mt-caret
> +      momeemt

Could you add yourself in another commit?
