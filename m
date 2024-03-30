From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spark: 3.5.0->3.5.1
Date: Sat, 30 Mar 2024 22:47:37 +0000
Message-ID: <297234.r1970066204@nixpkgs.nixlore.dev>
In-Reply-To: <297234@nixpkgs.nixlore.dev>
References: <297234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297234#pullrequestreview-1970066204
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.

Result of `nixpkgs-review pr 297234` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python312Packages.dask-yarn
- python312Packages.dask-yarn.dist
- python312Packages.skein
- python312Packages.skein.dist

  8 packages built:

- hadoop (hadoop3 ,hadoop_3_3)
- pig
- python311Packages.dask-yarn
- python311Packages.dask-yarn.dist
- python311Packages.skein
- python311Packages.skein.dist
- spark (spark3 ,spark_3_5)
- spark_3_4

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
