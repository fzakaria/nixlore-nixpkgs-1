From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: Remove use of apple_sdk framework stub paths
Date: Sat, 19 Apr 2025 15:47:07 +0000
Message-ID: <399040.r2780009807@nixpkgs.nixlore.dev>
In-Reply-To: <399040@nixpkgs.nixlore.dev>
References: <399040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399040#pullrequestreview-2780009807
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Okay, when I said I’d run `nixpkgs-review` I hadn’t looked at the rebuilds total. But I built every directly touched package on `x86_64-darwin` except for `xorg.xorgserver` (didn’t want to build on `staging` and too lazy to test it on top of the `libAppleWM` change, plus it was broken before anyway), `bullet-roboschool` (broken on `x86_64-darwin`), and `gildas` (just takes too long). Thank you!

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
