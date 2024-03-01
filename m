From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.bioacoustics: added deps to fix build
Date: Fri, 01 Mar 2024 22:18:09 +0000
Message-ID: <289806.r1912174176@nixpkgs.nixlore.dev>
In-Reply-To: <289806@nixpkgs.nixlore.dev>
References: <289806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289806#pullrequestreview-1912174176
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking good.
```r
> library(bioacoustics)
> data(myotis); spectro(myotis, tlim = c(1, 2))
```
![image](https://github.com/NixOS/nixpkgs/assets/8224569/532e0100-7a2e-451f-a2c0-78b8d45445be)

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
