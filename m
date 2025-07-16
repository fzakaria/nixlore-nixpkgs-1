From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Wed, 16 Jul 2025 16:22:36 +0000
Message-ID: <406568.c3079360694@nixpkgs.nixlore.dev>
In-Reply-To: <406568@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#issuecomment-3079360694
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@djacu if you have the time, would you mind giving the docs a once-over?

I'd be interested in hearing more about how to best organize the content we have.

For instance, I know the Python docs split out package set maintenance into its own section (https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#package-set-maintenance-python-package-set-maintenance), whereas I have it under Contributing. I'm leaning towards moving it out as well -- thoughts?

And I very badly want to include (and, well, find the time to write) an FAQ.

Also, I suppose including something akin to a Reference section which describes the various hooks we have and how they interact with different package managers would be beneficial.
