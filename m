From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: init at 12.1
Date: Tue, 05 Mar 2024 10:45:18 +0000
Message-ID: <293326.rc1512612601@nixpkgs.nixlore.dev>
In-Reply-To: <293326.patch.a080ce59f0bf@nixpkgs.nixlore.dev>
References: <293326@nixpkgs.nixlore.dev> <293326.patch.a080ce59f0bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293326#discussion_r1512612601
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "technitium-dns-server";
> +  version = "12.0.1";
> +
> +  src = fetchurl {
> +    url = "https://download.technitium.com/dns/archive/${version}/DnsServerPortable.tar.gz";
> +    sha256 = "sha256-QGeuWVvE/eVZImUOUj3nP4b0sBSz55h1PTUMq5lCvIE=";

```suggestion
    hash = "sha256-QGeuWVvE/eVZImUOUj3nP4b0sBSz55h1PTUMq5lCvIE=";
```
