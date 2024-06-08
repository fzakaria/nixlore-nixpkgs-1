From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyglot: init at version 3.5.1
Date: Sat, 08 Jun 2024 20:15:47 +0000
Message-ID: <316541.rc1632102757@nixpkgs.nixlore.dev>
In-Reply-To: <316541.rc1630238317@nixpkgs.nixlore.dev>
References: <316541@nixpkgs.nixlore.dev> <316541.rc1630238317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316541#discussion_r1632102757
X-GitHub-Login: Noodlez1232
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

I don't have a Mac, and the build process for Mac is different, so I'm not sure if I could figure out how to build it. If you have any advice on that, I'd appreciate it.
