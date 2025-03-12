From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlafmt: init at 0.3.0
Date: Wed, 12 Mar 2025 11:12:44 +0000
Message-ID: <389162.rc1991240631@nixpkgs.nixlore.dev>
In-Reply-To: <389162.patch.3e1c7a9f0ef5@nixpkgs.nixlore.dev>
References: <389162@nixpkgs.nixlore.dev> <389162.patch.3e1c7a9f0ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389162#discussion_r1991240631
X-GitHub-Login: FliegendeWurst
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
> +  meta = {
> +    description = "Formatter for TLA+ specs";
> +    homepage = "https://github.com/domodwyer/tlafmt";
> +    license = lib.licenses.apsl20;

```suggestion
    license = lib.licenses.asl20;
```
