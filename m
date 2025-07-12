From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deezer-enhanced: init at 1.3.0
Date: Sat, 12 Jul 2025 22:12:02 +0000
Message-ID: <424686.rc2202949701@nixpkgs.nixlore.dev>
In-Reply-To: <424686.patch.5b0ee73c31b0@nixpkgs.nixlore.dev>
References: <424686@nixpkgs.nixlore.dev> <424686.patch.5b0ee73c31b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424686#discussion_r2202949701
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deezer-enhanced/package.nix b/pkgs/by-name/de/deezer-enhanced/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "deezer-enhanced";
> +  version = "1.2.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/duzda/${pname}/releases/download/v${version}/${pname}_${version}_amd64.deb";

```suggestion
    url = "https://github.com/duzda/deezer-enhanced/releases/download/v${version}/deezer-enhanced_${version}_amd64.deb";
```
