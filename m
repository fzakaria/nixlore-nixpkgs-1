From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nvidia-ml-py: 12.555.43 -> 12.560.30
Date: Sat, 05 Oct 2024 22:14:36 +0000
Message-ID: <346660.c2395211768@nixpkgs.nixlore.dev>
In-Reply-To: <346660@nixpkgs.nixlore.dev>
References: <346660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346660#issuecomment-2395211768
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weird, when running `nixpkgs-review` on my side, it tries to build `python3Packages.circus` and fails (hangs forever + failing tests).

Weird. python312Packages.circus @0.18.0 downloads from Hydra. Also works for 3.11. I don't see any dependencies that would trigger a rebuild based on your PR.

(I'm a little annoyed that the circus derivation built from PyPi instead of source.)
