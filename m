From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guymager: init at 0.8.13
Date: Fri, 12 Jul 2024 02:57:30 +0000
Message-ID: <278529.rc1675046557@nixpkgs.nixlore.dev>
In-Reply-To: <278529.rc1675040973@nixpkgs.nixlore.dev>
References: <278529@nixpkgs.nixlore.dev> <278529.rc1675040973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278529#discussion_r1675046557
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguytools/package.nix b/pkgs/by-name/li/libguytools/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A small programming toolbox";
> +    mainProgram = "libguytools";
> +    homepage = "https://libguytools.sourceforge.io";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.unix;
> +    license = licenses.gpl2Plus;

Also, is this supported on darwin? Project page only mentions linux support, and CI fails to build it on darwin
