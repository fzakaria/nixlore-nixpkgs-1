From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: CRAN and BioC update
Date: Mon, 19 Aug 2024 09:21:06 +0000
Message-ID: <335717.c2296087772@nixpkgs.nixlore.dev>
In-Reply-To: <335717@nixpkgs.nixlore.dev>
References: <335717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335717#issuecomment-2296087772
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some geospatial packages all seem to complain about the same stuff (for example, icosa):

```
Error in dyn.load(file, DLLpath = DLLpath, ...) : 
  unable to load shared object '/nix/store/ahylc62sv6s1rb463j62f4ybnich4bxw-r-sf-1.0-16/library/sf/libs/sf.so':
  /nix/store/4fmsvqn1x08619vs00flb74wrqxmys7d-libspatialite-5.1.0/lib/libspatialite.so.8: undefined symbol: xmlNanoHTTPCleanup, version LIBXML2_2.4.30
```

Could it be because of: https://github.com/NixOS/nixpkgs/commit/557a43bb13edb7d1563d84a7206d42be20385126

?
