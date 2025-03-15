From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anakron: init at 0.3.1
Date: Sat, 15 Mar 2025 19:13:28 +0000
Message-ID: <389852.rc1997240675@nixpkgs.nixlore.dev>
In-Reply-To: <389852.patch.6a0dfad3eace@nixpkgs.nixlore.dev>
References: <389852@nixpkgs.nixlore.dev> <389852.patch.6a0dfad3eace@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389852#discussion_r1997240675
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anakron/package.nix b/pkgs/by-name/an/anakron/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A thicc retrofuturistic bitmap font made for the modern screen";
> +    homepage = "https://github.com/molarmanful/ANAKRON";
> +    license = licenses.ofl;
> +    platforms = platforms.all;

add yourself as a maintainer or find a willing adopter
