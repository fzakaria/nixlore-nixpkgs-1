From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: allow for jobservers across multiple nix builds
Date: Sat, 15 Feb 2025 22:30:07 +0000
Message-ID: <314888.c2661130495@nixpkgs.nixlore.dev>
In-Reply-To: <314888@nixpkgs.nixlore.dev>
References: <314888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314888#issuecomment-2661130495
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI for anyone looking at this in the future: the state of this is that various people are talking about this in Lix and something better may appear eventually, but the approach of Make jobservers really does not work and a new protocol needs to exist. Here's a pad where it is being discussed: https://pad.lix.systems/lix-jobserver
