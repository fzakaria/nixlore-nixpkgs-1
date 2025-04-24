From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-utils: init at 3.1.1
Date: Thu, 24 Apr 2025 16:32:44 +0000
Message-ID: <401219.r2791841140@nixpkgs.nixlore.dev>
In-Reply-To: <401219@nixpkgs.nixlore.dev>
References: <401219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401219#pullrequestreview-2791841140
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The repository contains tests; you should build these too.
They also contain a `test/gtest_vendor`, which you should remove from the tree, and prefer `gtest` from nixpkgs instead.
