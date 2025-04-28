From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] satochip-utils: init at 0.4.0-beta
Date: Mon, 28 Apr 2025 22:55:06 +0000
Message-ID: <402608.rc2064971497@nixpkgs.nixlore.dev>
In-Reply-To: <402608.patch.fed53c1e4d69@nixpkgs.nixlore.dev>
References: <402608@nixpkgs.nixlore.dev> <402608.patch.fed53c1e4d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402608#discussion_r2064971497
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycryptotools/default.nix b/pkgs/development/python-modules/pycryptotools/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "pycryptotools";
> +  version = "0.3.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-oXvBit2Z8o6QXC12ob1jX9A0wsev6Kfbtwz/fBmnRls=";

use `hash` instead of `sha256`
```suggestion
    hash = "sha256-oXvBit2Z8o6QXC12ob1jX9A0wsev6Kfbtwz/fBmnRls=";
```
