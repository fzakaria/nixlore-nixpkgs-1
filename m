From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts: Make more of occivink's scripts available
Date: Sat, 10 Aug 2024 20:45:50 +0000
Message-ID: <330944.r2231686244@nixpkgs.nixlore.dev>
In-Reply-To: <330944@nixpkgs.nixlore.dev>
References: <330944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330944#pullrequestreview-2231686244
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good thanks. Note that we're trying to get rid of periods in `meta.description` (see https://github.com/NixOS/nixpkgs/pull/317959 for prior effort).

Don't want to bother you with this since I think it should be handled automatically by tooling and the `blacklistExtensions` description was misleading, so I'll merge this now and the descriptions can be fixed later. Thanks for contributing!

Reviewed-by: donovanglover <donovanglover@users.noreply.github.com>
