From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lz4json: init at 2-unstable-2019-12-29
Date: Tue, 12 Nov 2024 00:40:16 +0000
Message-ID: <327009.rc1837340212@nixpkgs.nixlore.dev>
In-Reply-To: <327009.rc1835531466@nixpkgs.nixlore.dev>
References: <327009@nixpkgs.nixlore.dev> <327009.rc1835531466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327009#discussion_r1837340212
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lz/lz4json/package.nix b/pkgs/by-name/lz/lz4json/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mkdir -p $out/bin
> +    install -D lz4jsoncat $out/bin/lz4jsoncat
> +  '';
> +
> +  meta = {
> +    description = "LZ4 JSON compressor for Mozilla proprietary format";
> +    homepage = "https://github.com/andikleen/lz4json";
> +    license = lib.licenses.unfree;

It is likely be BSD2, but the only part of license text is written or does not have LICENSE file which contains a full license text. So I was unsure. This really meant to be BSD2 clause.
