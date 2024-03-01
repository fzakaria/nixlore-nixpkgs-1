From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpackages.RcppCGAL: fixed build
Date: Fri, 01 Mar 2024 22:08:18 +0000
Message-ID: <289775.r1912150277@nixpkgs.nixlore.dev>
In-Reply-To: <289775@nixpkgs.nixlore.dev>
References: <289775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289775#pullrequestreview-1912150277
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Otherwise it looks OK
```r
> RcppCGAL::cgal_version()
This package is bundled with CGAL version 5.6.
> RcppCGAL::cgal_is_installed()
[1] TRUE

```
