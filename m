From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] objfw: init at 1.1.7
Date: Fri, 18 Oct 2024 13:52:55 +0000
Message-ID: <348756.rc1806530324@nixpkgs.nixlore.dev>
In-Reply-To: <348756.patch.31e169d2be96@nixpkgs.nixlore.dev>
References: <348756@nixpkgs.nixlore.dev> <348756.patch.31e169d2be96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348756#discussion_r1806530324
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  doCheck = true;
> +  checkPhase = "make check";
> +
> +  installPhase = "make install";
> +
> +  meta = with lib; {

No nested `with lib`.
