From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.RationalMatrix: added deps
Date: Fri, 01 Mar 2024 23:00:14 +0000
Message-ID: <289828.r1912212708@nixpkgs.nixlore.dev>
In-Reply-To: <289828@nixpkgs.nixlore.dev>
References: <289828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289828#pullrequestreview-1912212708
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

What a neat package! And it works, too.
```r
> example(package = "RationalMatrix", topic = "Qrange")

Qrange> library(RationalMatrix)

Qrange> set.seed(666L)

Qrange> M <- matrix(rpois(15L, 6), 3L, 5L)

Qrange> Qrange(M)
     [,1]   [,2]   [,3] 
[1,] "8/1"  "11/1" "4/1"
[2,] "4/1"  "6/1"  "8/1"
[3,] "11/1" "1/1"  "1/1"

```

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
