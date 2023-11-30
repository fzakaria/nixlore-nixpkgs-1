From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litterbox: init at 1.9
Date: Thu, 30 Nov 2023 20:30:13 +0000
Message-ID: <266526.rc1411227132@nixpkgs.nixlore.dev>
In-Reply-To: <266526.patch.5c2dd96da8dc@nixpkgs.nixlore.dev>
References: <266526@nixpkgs.nixlore.dev> <266526.patch.5c2dd96da8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266526#discussion_r1411227132
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/litterbox/package.nix b/pkgs/by-name/li/litterbox/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "litterbox";
> +  version = "1.9";
> +
> +  src = fetchzip {
> +    url = "https://git.causal.agency/litterbox/snapshot/litterbox-${version}.tar.gz";
> +    sha256 = "sha256-w4qW7J5CKm+hXHsNNbl9roBslHD14JOe0Nj5WntETqM=";

```suggestion
    hash = "sha256-w4qW7J5CKm+hXHsNNbl9roBslHD14JOe0Nj5WntETqM=";
```
