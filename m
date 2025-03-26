From: "zmitchell" <zmitchell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: fix to detect CUDA libraries
Date: Wed, 26 Mar 2025 01:42:46 +0000
Message-ID: <392458.c2753032190@nixpkgs.nixlore.dev>
In-Reply-To: <392458@nixpkgs.nixlore.dev>
References: <392458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392458#issuecomment-2753032190
X-GitHub-Login: zmitchell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the second commit to remove the extraneous CMAKE flag.

> Do you have any interest in the cudatoolkit removal and addition to release-cuda.nix as mentioned https://github.com/NixOS/nixpkgs/issues/305891#issuecomment-2447526422? Don't think not doing it needs to be a blocker though -- I can also grab it later.

I'd rather that be a different PR. As it stands I can't even test this because I run out of memory building it. I plan to buy more RAM so I can test things like this in the future.
