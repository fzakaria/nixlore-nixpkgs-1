From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Wed, 28 Feb 2024 22:21:02 +0000
Message-ID: <282377.c1970017802@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1970017802
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be very happy to have these changes reverted for now, to then spend some time cleaning them up and writing NixOS tests (and perhaps working on fixing `environment.etc`) and later getting these changes merged again with more eyes on it. I'd imagine that reverting now would cause less additional breakage than leaving this as-is.
As @K900 mentioned, the *why* for me was mostly packages that provide pre-configured filter-chains / scripts managing nodes for specific hardware like asahi-audio @eclairevoyant.
