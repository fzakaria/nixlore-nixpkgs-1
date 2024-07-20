From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv2: fix clang builds
Date: Sat, 20 Jul 2024 18:06:58 +0000
Message-ID: <328702.r2190035579@nixpkgs.nixlore.dev>
In-Reply-To: <328702@nixpkgs.nixlore.dev>
References: <328702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328702#pullrequestreview-2190035579
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, but I hope we can get rid of this package at some point. It has only four reverse dependencies, none of which advertise Darwin support, and one of which is just the binary Mathematica distribution…

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
