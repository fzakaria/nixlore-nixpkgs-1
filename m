From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.stpphawkes: fixed build
Date: Fri, 01 Mar 2024 22:01:20 +0000
Message-ID: <289309.r1912146048@nixpkgs.nixlore.dev>
In-Reply-To: <289309@nixpkgs.nixlore.dev>
References: <289309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289309#pullrequestreview-1912146048
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```r
> times = stpphawkes::simulate_temporal(.5,.1,.5,c(0,10),numeric())
> times
          [,1]
[1,] 0.5088147
[2,] 2.0648180
[3,] 2.3322849
[4,] 4.6192622
[5,] 5.3376059
[6,] 9.3796502
```
LGTM.

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
