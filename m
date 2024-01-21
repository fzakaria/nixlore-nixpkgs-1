From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda: fix gcc 13 build with 3 debian patches.
Date: Sun, 21 Jan 2024 04:06:37 +0000
Message-ID: <282444.c1902494985@nixpkgs.nixlore.dev>
In-Reply-To: <282444@nixpkgs.nixlore.dev>
References: <282444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282444#issuecomment-1902494985
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like upstream has these fixed in the master branch as well (independent of the Debian patches):

* https://github.com/CleverRaven/Cataclysm-DDA/commit/9ffcd2bb42b84ee4a8d13d5eb549a95cfeb19b0d
* https://github.com/CleverRaven/Cataclysm-DDA/commit/99edf38643bd71f52f5878aa4445ff61fb5efa7d

Haven't checked if they apply cleanly, so the Debian patches might be preferable here. Would be a good idea to include a comment that says something like "Fixes for failing build with GCC13, remove on updating to next release after 0.G"
