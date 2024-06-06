From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyglot: init at version 3.5.1
Date: Thu, 06 Jun 2024 20:58:54 +0000
Message-ID: <316541.rc1630238317@nixpkgs.nixlore.dev>
In-Reply-To: <316541.patch.73acdf801667@nixpkgs.nixlore.dev>
References: <316541@nixpkgs.nixlore.dev> <316541.patch.73acdf801667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316541#discussion_r1630238317
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polyglot/package.nix b/pkgs/by-name/po/polyglot/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  meta = {
> +    description = "A conlang construction toolkit";
> +    homepage = "https://draquet.github.io/PolyGlot/readme.html";
> +    changelog = "https://github.com/DraqueT/PolyGlot/releases/tag/${version}";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.noodlez1232 ];
> +    platforms = lib.platforms.linux;

The PolyGlot website has binaries for macOS too
```suggestion
    platforms = lib.platforms.all;
```
