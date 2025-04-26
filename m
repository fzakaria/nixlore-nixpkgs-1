From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport 24.11] teleport_17: 17.4.2 -> 17.4.5; teleport_16: 16.5.0 -> 16.5.3; teleport_15: 15.4.30 -> 15.4.33
Date: Sat, 26 Apr 2025 17:26:09 +0000
Message-ID: <401346.c2832455024@nixpkgs.nixlore.dev>
In-Reply-To: <401346@nixpkgs.nixlore.dev>
References: <401346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401346#issuecomment-2832455024
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't try to build to completion, but it looks like nodejs_20 is already failing on release-24.11 right now. Otherwise it would have been pulled from cache for me. So, yeah I think there is nothing to worry about here for this PR.
