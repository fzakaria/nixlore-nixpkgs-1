From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.citeproc-py: Remove nose dependency and re-enable tests
Date: Fri, 26 Jul 2024 20:26:31 +0000
Message-ID: <330237.r2202706217@nixpkgs.nixlore.dev>
In-Reply-To: <330237@nixpkgs.nixlore.dev>
References: <330237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330237#pullrequestreview-2202706217
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like this project [might actually be becoming active again](https://github.com/citeproc-py/citeproc-py/issues/136). They’ve moved to pynose upstream, but just as a test runner, so using `pytestCheckHook` should be fine.

There have been a bunch of fix commits since the last release, so maybe we should pin an unstable version until they figure out doing releases again.
