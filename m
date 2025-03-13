From: "Ciflire" <Ciflire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlafmt: init at 0.3.0
Date: Thu, 13 Mar 2025 07:33:02 +0000
Message-ID: <389162.rc1992937425@nixpkgs.nixlore.dev>
In-Reply-To: <389162.rc1992934038@nixpkgs.nixlore.dev>
References: <389162@nixpkgs.nixlore.dev> <389162.rc1992934038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389162#discussion_r1992937425
X-GitHub-Login: Ciflire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlafmt/package.nix b/pkgs/by-name/tl/tlafmt/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  useFetchCargoVendor = true;
> +
> +  cargoHash = "sha256-765tp4wUh7G92vaoViufo6Kk2c/w2d1XjZ3aN5UUAv0=";
> +
> +  meta = with lib; {
> +    description = "A formatter for TLA+ specs";
> +    homepage = "https://github.com/domodwyer/tlafmt";
> +    license = licenses.apsl20;

~~god, i wonder why that happened sorry~~
Fixed from here -> forgot to pull -> force push to squash commits sorry, should be fine now
- removed `with lib`
- changed license
- changed description
