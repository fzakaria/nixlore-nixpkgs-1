From: "eduhoribe" <eduhoribe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-24.11] orca-slicer: v2.3.0-rc -> v2.3.0
Date: Sat, 29 Mar 2025 01:24:05 +0000
Message-ID: <392957.c2762970384@nixpkgs.nixlore.dev>
In-Reply-To: <392957@nixpkgs.nixlore.dev>
References: <392957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392957#issuecomment-2762970384
X-GitHub-Login: eduhoribe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not in a rush to backport this to the release branch. I've already built the package and installed it locally, so I think we should try to do this backport the proper way™, especially because I want to get my hands dirty with nix.

To make this PR more slim, I'm going to create another one on master just to fix the package compilation on GCC < 14.

Then…about `libnoise`…should we just backport it as is on master or try to use the Orca Slicer fork? The current one kind of screams "unstable" with its version, even though the code should be pretty much the same.
