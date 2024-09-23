From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] benzene: init at 0-unstable-2022-12-18
Date: Mon, 23 Sep 2024 03:41:31 +0000
Message-ID: <341090.rc1770744250@nixpkgs.nixlore.dev>
In-Reply-To: <341090.patch.a60eddf7211d@nixpkgs.nixlore.dev>
References: <341090@nixpkgs.nixlore.dev> <341090.patch.a60eddf7211d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341090#discussion_r1770744250
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/benzene/package.nix b/pkgs/by-name/be/benzene/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    cp src/wolve/wolve $out/bin/wolve
> +    cp -r ../share $out/share/
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Software for playing and solving the game of Hex";
> +    homepage = "https://github.com/cgao3/benzene-vanilla-cmake";

changelog miss.
