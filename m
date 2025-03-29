From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphhopper: init at 10.2
Date: Sat, 29 Mar 2025 01:51:59 +0000
Message-ID: <394116.rc2019667652@nixpkgs.nixlore.dev>
In-Reply-To: <394116.patch.d79dde0c98d7@nixpkgs.nixlore.dev>
References: <394116@nixpkgs.nixlore.dev> <394116.patch.d79dde0c98d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394116#discussion_r2019667652
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphhopper/package.nix b/pkgs/by-name/gr/graphhopper/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +      -DskipTests
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +
> +    ln -s ${mvnDeps}/.m2 $out/lib
> +    cp ./web/target/graphhopper-web-${version}-SNAPSHOT.jar $out/bin/graphhopper-web-${version}-SNAPSHOT.jar

same as above but for install
