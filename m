From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {motoc,zpool-auto-expand-partitions}: use fetchCargoVendor
Date: Tue, 25 Mar 2025 01:26:06 +0000
Message-ID: <392907.c2749800726@nixpkgs.nixlore.dev>
In-Reply-To: <392907@nixpkgs.nixlore.dev>
References: <392907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392907#issuecomment-2749800726
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for bring this up

It seems that crunchy-cli was [sunset by upstream](https://github.com/crunchy-labs/crunchy-cli/issues/362) quite a while back, I'll drop the package in a separate PR

If you prefer to merge this first then drop the package, please lmk
