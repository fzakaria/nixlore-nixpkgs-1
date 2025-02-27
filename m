From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] postgresqlPackages.h3-pg: 4.1.4 -> 4.2.2
Date: Thu, 27 Feb 2025 18:02:02 +0000
Message-ID: <385527.c2688711819@nixpkgs.nixlore.dev>
In-Reply-To: <385527@nixpkgs.nixlore.dev>
References: <385527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385527#issuecomment-2688711819
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with:

```
       > /build/source/h3/src/binding/regions.c:243:13: error: call to undeclared function 'maxPolygonToCellsSizeExperimental'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
       >   243 |                 h3_assert(maxPolygonToCellsSizeExperimental(&polygon, resolution, flags, &maxSize));
       >       |                           ^
       > /build/source/h3/src/binding/regions.c:246:13: error: call to undeclared function 'polygonToCellsExperimental'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
       >   246 |                 h3_assert(polygonToCellsExperimental(&polygon, resolution, flags, maxSize, indices));
```
