From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isa-l: 2.31.0 -> 2.31.0-unstable-2024-04-25 to fix compilation on aarch64-darwin
Date: Wed, 23 Oct 2024 10:50:47 +0000
Message-ID: <350167.c2431718316@nixpkgs.nixlore.dev>
In-Reply-To: <350167@nixpkgs.nixlore.dev>
References: <350167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350167#issuecomment-2431718316
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To err on the safe side, I added some package tests guarding the functionality of `igzip` to automate cross-platform functionality testing. They are available as `i-sal.tests.igzip-compression` and `isa-l.tests.igzip-decompression`, using `isa-l.tests.nar-nixpkgs-lib` as the sample file and `gzip` as the reference implementation.

@GaetanLepage, could you help build the tests on aarch64-darwin?
