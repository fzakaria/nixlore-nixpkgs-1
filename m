From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: add linux plartform, 0.47.10 -> 0.54.3
Date: Sat, 31 Aug 2024 22:30:37 +0000
Message-ID: <338533.r2274147607@nixpkgs.nixlore.dev>
In-Reply-To: <338533@nixpkgs.nixlore.dev>
References: <338533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338533#pullrequestreview-2274147607
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

These changes look good, thank you for doing this! My only suggestion is to add a simple sanity check that uses `testers.testVersion` to run `swiftformat --version` and verify that the executable runs as expected.

Reviewed-by: bdesham <bdesham@users.noreply.github.com>
