From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rustic: init module
Date: Sun, 25 May 2025 17:51:57 +0000
Message-ID: <373042.c2907973867@nixpkgs.nixlore.dev>
In-Reply-To: <373042@nixpkgs.nixlore.dev>
References: <373042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373042#issuecomment-2907973867
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll leave the PR open so that it's easy to find for anyone who'd want to make a `rustic` module. This is mostly done, but still needs a bit of work listed in my previous comment, and `rustic` should be updated to a version that has [this PR](https://github.com/rustic-rs/rustic/pull/1404) landed so that it publishes the metrics.

On my end I'm already using this module on my local machine as an extra module, and will keep doing so until I get some notification that it landed upstream.
