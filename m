From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhd: fix for python module failing to install
Date: Sun, 28 Apr 2024 12:16:31 +0000
Message-ID: <306273.c2081466182@nixpkgs.nixlore.dev>
In-Reply-To: <306273@nixpkgs.nixlore.dev>
References: <306273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306273#issuecomment-2081466182
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so I investigated this a bit further, and I found a solution already supported by upstream's cmake option `UHD_PYTHON_DIR`. I opened #307435 as an alternative to this PR. I also checked that `gnuradio{,3_{8,9}}{,Minimal}`, which all depend on `uhdMinimal` (that doesn't install the Python API), still build with this change. Your approval that it produces a desired layout is welcome.
