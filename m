From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jax: add missing cuda libraries
Date: Sun, 02 Feb 2025 04:32:46 +0000
Message-ID: <375186.c2629238193@nixpkgs.nixlore.dev>
In-Reply-To: <375186@nixpkgs.nixlore.dev>
References: <375186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375186#issuecomment-2629238193
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also like to test xla custom calls, but as mentioned in the PR body I don't have a clean minimum working example for this. I'm planning on submitting a PR for [jax-triton](https://jax-ml.github.io/jax-triton/) (which I think is an independently useful piece of software) and can test it there with a cuda test like jax's.
