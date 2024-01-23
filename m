From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Tue, 23 Jan 2024 22:56:01 +0000
Message-ID: <282912.c1907056229@nixpkgs.nixlore.dev>
In-Reply-To: <282912@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#issuecomment-1907056229
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess that's an interesting question. I'm about 50/50 linux / darwin day-to-day. Healthchecks is python / django and specifically includes MacOS-specific installation instructions -- turning the question around, why wouldn't one expect this package to build on macOS?

> And as there's no macOS server anymore, it might not be too relevant.

Plenty of people running Mac Minis as dandy little servers (and I'd argue that a used / refurb M1 mini can be pretty darn competitive in terms of cost / performance / power usage). nix-darwin and home-manager both work really well for configuring launchd agents.
