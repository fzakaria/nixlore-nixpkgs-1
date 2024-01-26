From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: add support for experimental features
Date: Fri, 26 Jan 2024 16:44:41 +0000
Message-ID: <280554.r1846113638@nixpkgs.nixlore.dev>
In-Reply-To: <280554@nixpkgs.nixlore.dev>
References: <280554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280554#pullrequestreview-1846113638
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As is this still triggers a pointless rebuild, and if this override is enabled for any packages directly in nixpkgs that's an immediate +1 on the already painful number of rebuilds whenever webkitgtk has updates.

But I'd agree that in its current state, where this is not enabled by default for any packages and just provides a trivial way of overriding this for your own use, it seems fine.
