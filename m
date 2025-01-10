From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] workflows: small refactors
Date: Fri, 10 Jan 2025 17:23:49 +0000
Message-ID: <371216.r2543025818@nixpkgs.nixlore.dev>
In-Reply-To: <371216@nixpkgs.nixlore.dev>
References: <371216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371216#pullrequestreview-2543025818
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is really nice, thank you!

The only feedback I have is that I don't think https://github.com/NixOS/nixpkgs/pull/371216/commits/27d5f29cdf986a7c621adc50c72405d6a5c68c2b should be done, because it could happen that the base branch changes between the different jobs. The original code "pinned" the base branch commit.
