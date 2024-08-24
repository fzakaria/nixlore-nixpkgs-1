From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.meta.licensesSpdx: mapping from SPDX ID to compatible licenses
Date: Sat, 24 Aug 2024 23:08:28 +0000
Message-ID: <333953.c2308568043@nixpkgs.nixlore.dev>
In-Reply-To: <333953@nixpkgs.nixlore.dev>
References: <333953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333953#issuecomment-2308568043
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why the groupBy? when would there be duplicate licenses? (if this is a general concern, maybe it should be added as an assert to licenses itself?)
> 
> Nice, that's a good idea!

More sidenotes: The list of licenses should ideally be automatically generated from the SPDX list directly somehow, and regularly updated, such that we don't even have to worry about that, and always have all the licenses available.
