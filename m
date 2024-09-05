From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magicard-cups-driver: init at 1.4.0
Date: Thu, 05 Sep 2024 14:13:54 +0000
Message-ID: <338852.rc1745627528@nixpkgs.nixlore.dev>
In-Reply-To: <338852.patch.573794c4f9be@nixpkgs.nixlore.dev>
References: <338852@nixpkgs.nixlore.dev> <338852.patch.573794c4f9be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338852#discussion_r1745627528
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magicard-cups-driver/package.nix b/pkgs/by-name/ma/magicard-cups-driver/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "magicard-cups-driver";
> +  version = "1.4.0";
> +
> +  src = fetchurl {
> +    url = "https://f08ddbe93aa02eaf9a6c-f08cd513e3a8c914f4f8f62af1786149.ssl.cf3.rackcdn.com/magicard_ltd-linux_driver-${version}.tar.gz";
> +    hash = "sha256-OAdpxnGMqVcf3bEtYQ9PACZFJvq8gzhGxuBBnliwoso=";

with changing the fetcher the hash also changes

```suggestion
    hash = "sha256-1k2Twn1JBizw/tzQ0xF1uJIecblRd6VurB7FAUop5F0=;
```
