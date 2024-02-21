From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.pak: fix build failure
Date: Wed, 21 Feb 2024 19:41:36 +0000
Message-ID: <290290.c1957774961@nixpkgs.nixlore.dev>
In-Reply-To: <290290@nixpkgs.nixlore.dev>
References: <290290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290290#issuecomment-1957774961
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've successfully built the package and was able to run it as well:

```
> pak::pak_sitrep()

* pak version:
- 0.7.1
* Version information:
- pak platform: aarch64-unknown-linux-gnu (current: aarch64-unknown-linux-gnu, compatible)
- pak repository: - (local install?)
* Optional packages missing:
- pillar
* Library path:
- /nix/store/y2iywxmgiq7x8dgpdlsijd89fbnxvh0s-r-pak-0.7.1/library
- /nix/store/wms80nf0lx7zh2a6vd6q2wl0imdy7b6x-R-4.3.2/lib/R/library
* pak is installed at /nix/store/y2iywxmgiq7x8dgpdlsijd89fbnxvh0s-r-pak-0.7.1/library/pak.
* Dependency versions:
- callr      3.7.3     
- cli        3.6.1.9000
- curl       5.2.0     
- desc       1.4.3     
- filelock   1.0.2     
- jsonlite   1.8.8     
- lpSolve    5.6.20    
- pkgbuild   1.4.3     
- pkgcache   2.2.1     
- pkgdepends 0.7.0.9000
- pkgsearch  3.1.3     
- processx   3.8.3     
- ps         1.7.5     
- R6         2.5.1     
- zip        2.3.0     
* Dependencies can be loaded
```

Looks good to me!
