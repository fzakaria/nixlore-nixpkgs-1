From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.apsimx: fixed build
Date: Fri, 01 Mar 2024 22:37:00 +0000
Message-ID: <289818.r1912190791@nixpkgs.nixlore.dev>
In-Reply-To: <289818@nixpkgs.nixlore.dev>
References: <289818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289818#pullrequestreview-1912190791
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the package builds, it seems not to be working. There's a warning while attaching the lib, and the examples don't work.
```r
library(apsimx)
which: no mono in (/nix/store/....)
APSIM(X) not found.
                        If APSIM(X) is installed in an alternative location,
                        set paths manually using 'apsimx_options' or 'apsim_options'.
                        You can still try as the package will look into the registry (under Windows)

> wheat <- apsimx_example("Wheat")
Error in apsimx_example("Wheat") : cannot find example file Wheat


```
