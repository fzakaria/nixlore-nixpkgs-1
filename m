From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.meta.licensesSpdx: mapping from SPDX ID to compatible licenses
Date: Tue, 13 Aug 2024 15:40:42 +0000
Message-ID: <333953.c2286560821@nixpkgs.nixlore.dev>
In-Reply-To: <333953@nixpkgs.nixlore.dev>
References: <333953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333953#issuecomment-2286560821
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would the [recently-merged](https://github.com/NixOS/nixpkgs/pull/149990) [`getLicenseFromSpdxIdOr`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.meta.getLicenseFromSpdxIdOr) by @ShamrockLee already work for you too?

Not sure how I missed that, but it's super useful! It'll work for the current PR I'm working on that needed this, so I'm perfectly fine with closing, although I do think it's useful to expose nonetheless (though I do realise the quality of this PR, so it'd have to be a different one regardless) :) But perhaps the `spdxLicenses` variable from the mentioned PR should just be exposed instead? It'd also make the getLicenseFromSpdxId{,Or} implementations trivial. I'd be happy to make such a PR. :)
