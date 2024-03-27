From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Wed, 27 Mar 2024 14:22:43 +0000
Message-ID: <299429.c2022898738@nixpkgs.nixlore.dev>
In-Reply-To: <299429@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#issuecomment-2022898738
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yeah I forgot about the nix-community copy. I went to tiiuae because that's the one used still in the changes here

For existing PRs it can be good to use fetchpatch with the github .patch path for the commit.

For getting merges done in nix-community asking in the nix matrix might help

In some cases downgrades won't be accepted and the package will need to be updated to newer dependencies
