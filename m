From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty-graphics: init at 0.15.1
Date: Fri, 24 Oct 2025 13:00:42 +0000
Message-ID: <407258.c3443047233@nixpkgs.nixlore.dev>
In-Reply-To: <407258@nixpkgs.nixlore.dev>
References: <407258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407258#issuecomment-3443047233
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@VuiMuich @afh I only now noticed this PR because I was looking at https://github.com/NixOS/nixpkgs/pull/453142

One thing that's a bit of an issue here, is that now I'm also listed as a maintainer of the alacritty-graphics fork, even though I don't use that.
I am wondering if we should just have two derivations altogether so that we have two sets of meta, etc, since I am not really able to test the fork when I update alacritty, and the version seems to regularly lag behind.

The fact that the build steps for both are identical, is kind of accidental, and nothing guarantees that the fork won't introduce different features, tests to be ignored, dependencies, etc. At which point I wouldn't want to have the single nix expression become a huge mess of conditionals.

WDYT?
