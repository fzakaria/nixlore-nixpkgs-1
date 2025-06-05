From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gentium: 6.200 -> 7.000
Date: Thu, 05 Jun 2025 15:47:00 +0000
Message-ID: <414001.rc2129163612@nixpkgs.nixlore.dev>
In-Reply-To: <414001.patch.c93299fd4476@nixpkgs.nixlore.dev>
References: <414001@nixpkgs.nixlore.dev> <414001.patch.c93299fd4476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414001#discussion_r2129163612
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gentium-plus/package.nix b/pkgs/by-name/ge/gentium-plus/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    install -Dm644 *.ttf -t $out/share/fonts/truetype
> +    install -Dm644 FONTLOG.txt README.txt -t $out/share/doc/${pname}-${version}
> +    cp -r documentation $out/share/doc/${pname}-${version}
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Nit: It'd be nice to apply the `with lib;` and `finalAttrs` comments on the simply renamed file.
