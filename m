From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.dtc: fix build
Date: Mon, 28 Oct 2024 06:18:08 +0000
Message-ID: <349201.r2398035201@nixpkgs.nixlore.dev>
In-Reply-To: <349201@nixpkgs.nixlore.dev>
References: <349201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349201#pullrequestreview-2398035201
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I checked the hashes and ensured the commit was from the upstream PR. Though not yet merged, the upstream PR was approved by the upstream people.

nixpkgs-review stumbled upon Mic92/nixpkgs-review#408, but most changed packages were built successfully, with only 8 build failures. Some build failures are caused by failing to fetch the source. (Building them takes hours and tens of gibibytes of storage.)

I'm unsure if such changes that rebuild ~200 of packages on Linux should be merged into staging instead, and I haven't tested the device tree compiler's functionality manually. Otherwise, LGTM.

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
