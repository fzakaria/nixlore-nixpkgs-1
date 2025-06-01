From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 3.1.0 -> 3.4.1
Date: Sun, 01 Jun 2025 15:44:55 +0000
Message-ID: <412782.c2927441777@nixpkgs.nixlore.dev>
In-Reply-To: <412782@nixpkgs.nixlore.dev>
References: <412782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412782#issuecomment-2927441777
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fpletz They only added a test case for _this_ issue. Personally, I think waiting three hours in CI to look for any errors on startup is cheap/better as end-to-end coverage compared to suddenly having to run around reverting changes to stop users' deployments breaking.

This sounds like an upstream issue - there should be a debug build option or similar that allows for a quicker compaction test than sleeping for three hours and using build infrastructure irresponsibly.
