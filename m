From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyglot: init at version 3.5.1
Date: Mon, 11 Nov 2024 11:43:17 +0000
Message-ID: <316541.rc1836543927@nixpkgs.nixlore.dev>
In-Reply-To: <316541.patch.73acdf801667@nixpkgs.nixlore.dev>
References: <316541@nixpkgs.nixlore.dev> <316541.patch.73acdf801667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316541#discussion_r1836543927
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polyglot/package.nix b/pkgs/by-name/po/polyglot/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +    makeWrapper ${jre}/bin/java $out/bin/PolyGlot \
> +      --add-flags "-Djpackage.app-version=${version}" \
> +      --add-flags "-jar $out/share/PolyGlotLinA/PolyGlotLinA-${version}-jar-with-dependencies.jar"
> +  '';
> +
> +  meta = {
> +    description = "A conlang construction toolkit";

```suggestion
    description = "Conlang construction toolkit";
```
