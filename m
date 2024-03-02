From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.leidenAlg: fix build
Date: Sat, 02 Mar 2024 00:12:00 +0000
Message-ID: <292411.r1912336000@nixpkgs.nixlore.dev>
In-Reply-To: <292411@nixpkgs.nixlore.dev>
References: <292411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292411#pullrequestreview-1912336000
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works!
```r
> example(find_partition)
fnd_pr> library(igraph)
Attaching package: ‘igraph’
The following objects are masked from ‘package:stats’:

    decompose, spectrum

The following object is masked from ‘package:base’:

    union

fnd_pr> library(leidenAlg)
fnd_pr> g <- make_star(10)
fnd_pr> E(g)$weight <- seq(ecount(g))
fnd_pr> find_partition(g, E(g)$weight)
 [1] 0 1 2 3 4 5 6 7 8 9
```

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
