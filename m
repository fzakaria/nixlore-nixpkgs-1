From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python312Packages.]lightgbm: 4.5.0 -> 4.6.0
Date: Thu, 27 Mar 2025 18:16:37 +0000
Message-ID: <385918.c2759021080@nixpkgs.nixlore.dev>
In-Reply-To: <385918@nixpkgs.nixlore.dev>
References: <385918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385918#issuecomment-2759021080
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 👋🏻 hi, LightGBM maintainer here.
> 
> That issue you linked it the correct one for tracking LightGBM adding support for Boost 1.83+. Until there's a fix there, you might be able to apply a patch similar to what was done in `conda-forge`: [conda-forge/lightgbm-feedstock#69](https://github.com/conda-forge/lightgbm-feedstock/pull/69)

Thanks a lot @jameslamb, the patch seems to work perfectly!
