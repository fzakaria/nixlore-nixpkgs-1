From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.envs: Drop nose dependency; modernize
Date: Mon, 29 Jul 2024 11:09:40 +0000
Message-ID: <330762.r2204633653@nixpkgs.nixlore.dev>
In-Reply-To: <330762@nixpkgs.nixlore.dev>
References: <330762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330762#pullrequestreview-2204633653
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last time upstream did anything was to merge a compatibility fix by our very own @dotlambda in 2021 :(

But a lot of things indirectly depend on it, so I guess we can’t get rid of it. Thanks for keeping it going!
