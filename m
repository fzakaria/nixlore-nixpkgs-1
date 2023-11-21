From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] secure-delete: init at 3.1
Date: Tue, 21 Nov 2023 03:44:53 +0000
Message-ID: <268796.rc1399993864@nixpkgs.nixlore.dev>
In-Reply-To: <268796.patch.8fe1d4da6b63@nixpkgs.nixlore.dev>
References: <268796@nixpkgs.nixlore.dev> <268796.patch.8fe1d4da6b63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268796#discussion_r1399993864
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/secure-delete/package.nix b/pkgs/by-name/se/secure-delete/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "secure-delete";
> +  version = "3.1";
> +  src = fetchurl {
> +    url =
> +      "https://github.com/hackerschoice/THC-Archive/raw/96eeadb00075097c68bc2c6d10b0a7fbd5be8fae/Tools/secure_delete-${version}.tar.gz";
> +    sha256 = "1mgqvmxwy36rxjzgd1m0k0qjc7xwjs2nwc5v7gqvvwg3vk8ldn59";
> +  };

```suggestion
  pname = "secure-delete";
  version = "3.1";

  src = fetchurl {
    url = "https://github.com/hackerschoice/THC-Archive/raw/96eeadb00075097c68bc2c6d10b0a7fbd5be8fae/Tools/secure_delete-${version}.tar.gz";
    hash = "sha256-qdhG0dzj8b3xO7swboWWvB8mMZighva+7NkMz3vd+NU=";
  };
```
