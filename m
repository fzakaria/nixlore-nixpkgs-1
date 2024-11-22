From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: Build as a standalone without Python
Date: Fri, 22 Nov 2024 15:01:01 +0000
Message-ID: <357113.c2493957928@nixpkgs.nixlore.dev>
In-Reply-To: <357113@nixpkgs.nixlore.dev>
References: <357113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357113#issuecomment-2493957928
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build this on apple silicon by checking out the pull request and running `nix build .#uv`. This worked (while still slow). However I am having trouble getting `Nixpkgs-review pr --checkout commit 357113` to work as it seems to build all of the world (including gfortran and friends).

I would like to check that this pull request works on apple silicon - can somebody give me a hint how I can do so without having a compile farm?
