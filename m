From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Thu, 17 Jul 2025 05:09:04 +0000
Message-ID: <406568.c3082529393@nixpkgs.nixlore.dev>
In-Reply-To: <406568@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#issuecomment-3082529393
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @djacu if you have the time, would you mind giving the docs a once-over?
> 
> I'd be interested in hearing more about how to best organize the content we have.
> 
> For instance, I know the Python docs split out package set maintenance into its own section (https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#package-set-maintenance-python-package-set-maintenance), whereas I have it under Contributing. I'm leaning towards moving it out as well -- thoughts?
> 
> And I very badly want to include (and, well, find the time to write) an FAQ.
> 
> Also, I suppose including something akin to a Reference section which describes the various hooks we have and how they interact with different package managers would be beneficial.

All good things to aspire for. The really important thing here is that you have significantly improved the content. This PR is already improving a lot and takes a lot of mental effort.  I'd recommend moving forward with the PR and then think about restructuring in a future PR.

Just to get some thoughts out while I'm thinking about it. Your entire Contributing section is package set maintenance. Probably good to have maintenance be its own section and put guidelines in the contributing section similar to the Python docs. FAQs and/or common issues are definitely good to add. +1 on a reference section. To reiterate - next PR ;)
