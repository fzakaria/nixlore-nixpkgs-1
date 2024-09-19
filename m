From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gmt: 6.4.0 -> 6.5.0
Date: Thu, 19 Sep 2024 06:50:03 +0000
Message-ID: <340707.c2360132163@nixpkgs.nixlore.dev>
In-Reply-To: <340707@nixpkgs.nixlore.dev>
References: <340707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340707#issuecomment-2360132163
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe someone from the @NixOS/geospatial members can help here? I'm trying to fix the link phase error in `gmt`, which uses `libspatialite`, the error is:

```
/nix/store/d828ccvc2148g7m49hh3mzvyzwpipy46-binutils-2.42/bin/ld: /nix/store/wmlahsm7jjkxi69p0nhil35l63964acn-libspatialite-5.1.0/lib/libspatialite.so.8: undefined reference to `xmlNanoHTTPCleanup@LIBXML2_2.4.30'
```

Full build log is available here:

https://hydra.nixos.org/build/272613184

Other build logs can be found with `hydra-check gmt`.
