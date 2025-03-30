From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.normality: 2.5.0 -> 2.6.1
Date: Sun, 30 Mar 2025 22:05:00 +0000
Message-ID: <388015.r2728019650@nixpkgs.nixlore.dev>
In-Reply-To: <388015@nixpkgs.nixlore.dev>
References: <388015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388015#pullrequestreview-2728019650
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://github.com/NixOS/nixpkgs/pull/394733 will simply skip the test; it seems broken within `python3Packages.extractcode` and downwards, which is why `python3Packages.scancode-toolkit` fails to build.
This means this PR is fine, so I'll wait for the skip-test PR to be merged before running nixpkgs-review, but it LGTM.

Reviewed-by: bengsparks <bengsparks@users.noreply.github.com>
