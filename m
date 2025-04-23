From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.tensorflow-datasets: 4.9.7 -> 4.9.8
Date: Wed, 23 Apr 2025 16:35:09 +0000
Message-ID: <376040.c2824890423@nixpkgs.nixlore.dev>
In-Reply-To: <376040@nixpkgs.nixlore.dev>
References: <376040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376040#issuecomment-2824890423
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There you go :-) I needed to:
> 
>     * add `sortedcontainers` to `nativeCheckInputs`
> 
>     * exclude `tensorflow_datasets/datasets/imagenet2012_corrupted/imagenet2012_corrupted_dataset_builder_test.py`, as it was downloading from the internet
> 
>     * skip a few tests using `mlcroissant`, which is not packaged in nixpkgs yet.
> 
> 
> I think in the long run, we should probably package `mlcroissant`, as it brings better test coverage, but there's still plenty of tests for now.

Thanks a lot!

I have packaged `mlcroissant` in #401172
