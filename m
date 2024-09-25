From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] geos: 3.12.2 -> 3.13.0
Date: Wed, 25 Sep 2024 09:55:07 +0000
Message-ID: <344310.c2373616739@nixpkgs.nixlore.dev>
In-Reply-To: <344310@nixpkgs.nixlore.dev>
References: <344310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344310#issuecomment-2373616739
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix why-depends --derivation .#authentik .#geos

/nix/store/a69j53ff5ixa6mby5migxf04mb0v7nsl-authentik-2024.6.4.drv
└───/nix/store/zpxj9lbk0shppp3hp74psj8iwkaq2d36-python3-3.12.5-env.drv
    └───/nix/store/prr9yjd840ipwq8i2hs0inlv0lkcmibh-python3.12-psycopg-3.2.2.drv
        └───/nix/store/s9wirbpy10qs5a9h9d920nh9frix3i3w-python3.12-shapely-2.0.6.drv
            └───/nix/store/pys27lk906fx6ivczv5swrxpdvqq6w2n-geos-3.13.0.drv
```
