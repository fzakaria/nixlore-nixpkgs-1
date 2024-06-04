From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsForQt5.pix
Date: Tue, 04 Jun 2024 05:36:10 +0000
Message-ID: <317089.c2146650981@nixpkgs.nixlore.dev>
In-Reply-To: <317089@nixpkgs.nixlore.dev>
References: <317089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317089#issuecomment-2146650981
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

relevant error:

```
In file included from /build/pix-3.1.0/src/models/folders/placesmodel.cpp:10:
/nix/store/plhn175ayf1vvrkiw589mgyx5hp3s7k3-mauikit-imagetools-3.1.0/include/MauiKit3/ImageTools/cities.h:11:10: fatal error: kdtree.hpp: No such file or directory
   11 | #include "kdtree.hpp"
      |          ^~~~~~~~~~~~
In file included from /build/pix-3.1.0/src/models/cities/citiesmodel.cpp:3:
/nix/store/plhn175ayf1vvrkiw589mgyx5hp3s7k3-mauikit-imagetools-3.1.0/include/MauiKit3/ImageTools/cities.h:11:10: fatal error: kdtree.hpp: No such file or directory
   11 | #include "kdtree.hpp"
      |          ^~~~~~~~~~~~
```
