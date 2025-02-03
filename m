From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] part-db: init at 1.14.5
Date: Mon, 03 Feb 2025 20:08:17 +0000
Message-ID: <365249.rc1939959724@nixpkgs.nixlore.dev>
In-Reply-To: <365249.patch.10e92c183213@nixpkgs.nixlore.dev>
References: <365249@nixpkgs.nixlore.dev> <365249.patch.10e92c183213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365249#discussion_r1939959724
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/part-db/package.nix b/pkgs/by-name/pa/part-db/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    rm -rf $out/var/{cache,log}
> +    ln -s /var/lib/part-db/env.local $out/.env.local
> +    ln -s /var/log/part-db/ $out/var/log
> +    ln -s /var/cache/part-db/ $out/var/cache
> +  '';
> +
> +  meta = {
> +    description = "Part-DB is an Open source inventory management system for your electronic components";

The description should not start with the package name.
See https://nixos.org/manual/nixpkgs/stable/#var-meta-description
