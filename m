From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlafmt: init at 0.3.0
Date: Thu, 13 Mar 2025 07:30:09 +0000
Message-ID: <389162.rc1992934038@nixpkgs.nixlore.dev>
In-Reply-To: <389162.patch.3e1c7a9f0ef5@nixpkgs.nixlore.dev>
References: <389162@nixpkgs.nixlore.dev> <389162.patch.3e1c7a9f0ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389162#discussion_r1992934038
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
> +  meta = with lib; {
> +    description = "A formatter for TLA+ specs";
> +    homepage = "https://github.com/domodwyer/tlafmt";
> +    license = licenses.apsl20;

```suggestion
    license = licenses.asl20;
```
Missed this last time. `apsl20` is a different license
