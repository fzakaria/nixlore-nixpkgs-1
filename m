From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate from pytestFlagsArray to enabledTestPaths (the trivial ones)
Date: Thu, 12 Jun 2025 13:54:20 +0000
Message-ID: <403112.c2966851871@nixpkgs.nixlore.dev>
In-Reply-To: <403112@nixpkgs.nixlore.dev>
References: <403112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403112#issuecomment-2966851871
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure why you split those up in so many commits. I see no benefit for reviewing, but it must be a lot more work for you. Is that for ofborg?

It was for OfBorg, git-bisect and my prior experience that splitting commits made a PR cleaner, but now a single commit seems much easier to handle considering the number of changes.
