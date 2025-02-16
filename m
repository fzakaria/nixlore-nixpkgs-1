From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq2: 2.1.2 -> 2.1.6
Date: Sun, 16 Feb 2025 20:17:56 +0000
Message-ID: <380904.rc1957405544@nixpkgs.nixlore.dev>
In-Reply-To: <380904.patch.b9301b2be9ca@nixpkgs.nixlore.dev>
References: <380904@nixpkgs.nixlore.dev> <380904.patch.b9301b2be9ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380904#discussion_r1957405544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bisq2/package.nix b/pkgs/by-name/bi/bisq2/package.nix
> @@ -82,7 +82,7 @@ stdenvNoCC.mkDerivation rec {
>  
>    signature = fetchurl {
>      url = "https://github.com/bisq-network/bisq2/releases/download/v${version}/Bisq-${version}.deb.asc";
> -    sha256 = "sha256-WZhI8RDmb7nQqpCQJM86vrp8qQNg+mvRVdSPcDqgzxE=";
> +    sha256 = "sha256-17NjRIcDKlmqvX/zKVrahWd8qJEY+v25qP9yfFMPojw=";

```suggestion
    hash = "sha256-17NjRIcDKlmqvX/zKVrahWd8qJEY+v25qP9yfFMPojw=";
```
