From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_cataclysm-dda:_0.G_=E2=86=92_0.H,_clean_up_buil?= =?utf-8?q?dInputs,_fix_curses_build?=
Date: Thu, 12 Dec 2024 20:29:41 +0000
Message-ID: <353372.c2539956468@nixpkgs.nixlore.dev>
In-Reply-To: <353372@nixpkgs.nixlore.dev>
References: <353372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353372#issuecomment-2539956468
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm bumping `-git` yet again, since with the previous commit, [upstream was failing to build for darwin as well](https://github.com/CleverRaven/Cataclysm-DDA/commit/6b9889633bcd0e6a10f2f0c4c85595b48a8d5c1e). This hopefully addresses the aarch64-darwin failure. 

As to x86_64-darwin, it's less clear to me how to solve this, seeing how it's broken in nixpkgs-unstable, and seems to be related to it taking the wrong ifdef branch and trying to use APIs not available on platform.
