From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-library-desktop: init at 3.1.0
Date: Mon, 22 Sep 2025 17:23:33 +0000
Message-ID: <399610.rc2369529846@nixpkgs.nixlore.dev>
In-Reply-To: <399610.rc2369136309@nixpkgs.nixlore.dev>
References: <399610@nixpkgs.nixlore.dev> <399610.rc2369136309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399610#discussion_r2369529846
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z-/z-library-desktop/package.nix b/pkgs/by-name/z-/z-library-desktop/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  passthru.updateScript = ./update.rb;
> +
> +  meta = {
> +    homepage = "https://z-library.sk";
> +    description = "client for the online library Z-Library";
> +    license = lib.licenses.unfree; # Maintainers on AUR emailed the dev to confirm: https://pastebin.com/ss4Nr8pW
> +    platforms = lib.platforms.all;

I made some changes, but I don't have an aarch device to test it. Please try it.
