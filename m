From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regrippy: init at 2.0.1
Date: Mon, 09 Jun 2025 15:58:35 +0000
Message-ID: <412366.rc2135993926@nixpkgs.nixlore.dev>
In-Reply-To: <412366.patch.f76e058136cc@nixpkgs.nixlore.dev>
References: <412366@nixpkgs.nixlore.dev> <412366.patch.f76e058136cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412366#discussion_r2135993926
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regrippy/package.nix b/pkgs/by-name/re/regrippy/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = {
> +    description = "Modern Python-3-based alternative to RegRipper";
> +    homepage = "https://github.com/airbus-cert/regrippy";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [ mikehorn ];
> +    mainProgram = "regrip.py";

Not a fan of putting `.py` into path myself. Maybe `regrippy`?
