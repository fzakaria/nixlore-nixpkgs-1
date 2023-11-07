From: "quinn-dougherty" <quinn-dougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.vcfloat: fix
Date: Tue, 07 Nov 2023 17:19:04 +0000
Message-ID: <264881.c1799276550@nixpkgs.nixlore.dev>
In-Reply-To: <264881@nixpkgs.nixlore.dev>
References: <264881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264881#issuecomment-1799276550
X-GitHub-Login: quinn-dougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's great! I initially felt like I should've been able to figure that out, but double checked and `sourceRoot` is not documented in [this](https://ryantm.github.io/nixpkgs/languages-frameworks/coq/) guide, and that's the only guide I found besides reading other `coqPackages`. `postPatch` is not either, but they're both implied by the "It also takes other standard mkDerivation attributes" remark. If `sourceRoot` is just an alias for `src` then I'd be more familiar with it, otherwise I hadn't seen it before (nor had I seen being able to name a rootdir `source` instead of `$src`).
