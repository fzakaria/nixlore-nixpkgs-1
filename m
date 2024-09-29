From: "liyangau" <liyangau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deck: 1.40.2 -> 1.40.3
Date: Sun, 29 Sep 2024 01:16:29 +0000
Message-ID: <345095.c2381047165@nixpkgs.nixlore.dev>
In-Reply-To: <345095@nixpkgs.nixlore.dev>
References: <345095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345095#issuecomment-2381047165
X-GitHub-Login: liyangau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok. I guess I will wait for the next PR to use the merge bot.

By the way, I see two ways of using `buildGo123Module`, either use it directly on _package.nix_ or pass argument to `callPackage`.

Both works, which one is preferred?
