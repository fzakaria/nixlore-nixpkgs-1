From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages_12: 12.4 -> 12.8
Date: Wed, 26 Mar 2025 11:11:57 +0000
Message-ID: <390885.c2754045519@nixpkgs.nixlore.dev>
In-Reply-To: <390885@nixpkgs.nixlore.dev>
References: <390885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390885#issuecomment-2754045519
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it seems the fallout was small. The new build failures are listed here: https://hydra.nix-community.org/eval/356757

* `blender`
* `cholmod-extra`
* `gimp`
* `openmvg`
* `suitesparse`

and all are caused by the failure in the `suitesparse`

What puzzles me is that the same failure already happened earlier with older CUDA and was reported here: https://github.com/NixOS/nixpkgs/issues/348386

Will investigate and try to fix the issue in the upcoming days.
