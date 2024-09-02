From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfcgal: init at 1.5.2
Date: Mon, 02 Sep 2024 13:47:34 +0000
Message-ID: <338058.rc1740952280@nixpkgs.nixlore.dev>
In-Reply-To: <338058.r2275710055@nixpkgs.nixlore.dev>
References: <338058@nixpkgs.nixlore.dev> <338058.r2275710055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338058#discussion_r1740952280
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/SFCGAL/package.nix b/pkgs/by-name/sf/SFCGAL/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  patches = [ ./cmake-fix.patch ];
> +
> +  meta = with lib; {
> +    description = "C++ wrapper library around CGAL with the aim of supporting ISO 191007:2013 and OGC Simple Features for 3D operations";
> +    homepage = "https://sfcgal.gitlab.io/SFCGAL/";

changelog and mainPrograms here.
