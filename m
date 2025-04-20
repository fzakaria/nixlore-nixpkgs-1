From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove usage of deprecated apple_sdk frameworks
Date: Sun, 20 Apr 2025 00:47:13 +0000
Message-ID: <398707.c2816927148@nixpkgs.nixlore.dev>
In-Reply-To: <398707@nixpkgs.nixlore.dev>
References: <398707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398707#issuecomment-2816927148
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again!

I’ll look at the pending split‐out PRs tomorrow, then clean up any references to stubs this didn’t handle and move them to the aliases file with a warning. That should have us set for 25.05.

This is probably going to be a bit awkward with `master` → `staging` merges, but I’ll try to handle those as they come up.
