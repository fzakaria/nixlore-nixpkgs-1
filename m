From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: otb (OTBMosaicHeaderTest1.cxx.o)
Date: Wed, 04 Jun 2025 12:30:28 +0000
Message-ID: <413822.c2939858776@nixpkgs.nixlore.dev>
In-Reply-To: <413822@nixpkgs.nixlore.dev>
References: <413822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413822#issuecomment-2939858776
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OTB depends on `c-blosc` via `gdal`

```
$ nix why-depends .#otb .#c-blosc

/nix/store/gk8d512jxcm13zv6fbwjjd56a7qvfkk4-otb-10.0-unstable-2025-04-03
└───/nix/store/wilr8yxg8z3mj1fqd0080hvapjmbh8b7-gdal-3.11.0
    └───/nix/store/apmgbfavdrw83lk7kgdnvsy9a60k6c60-c-blosc-1.21.6
```
