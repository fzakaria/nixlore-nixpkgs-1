From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fancy-cat: init at 0.4.0
Date: Sun, 06 Apr 2025 00:59:54 +0000
Message-ID: <390759.rc2030005253@nixpkgs.nixlore.dev>
In-Reply-To: <390759.patch.b8bb358026f6@nixpkgs.nixlore.dev>
References: <390759@nixpkgs.nixlore.dev> <390759.patch.b8bb358026f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390759#discussion_r2030005253
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fancy-cat/package.nix b/pkgs/by-name/fa/fancy-cat/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  postPatch = ''
> +    ln -s ${callPackage ./build.zig.zon.nix { }} $ZIG_GLOBAL_CACHE_DIR/p
> +  '';
> +
> +  meta = {
> +    description = "PDF viewer for terminals using the Kitty image protocol";
> +    homepage = "https://github.com/freref/fancy-cat";
> +    license = lib.licenses.mit;

The repo is AGPL-3.0-or-later not MIT, this should be agpl3Plus
