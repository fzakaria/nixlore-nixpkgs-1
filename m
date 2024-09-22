From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.more-itertools: use `unittestCheckHook`
Date: Sun, 22 Sep 2024 23:55:16 +0000
Message-ID: <343822.c2367024514@nixpkgs.nixlore.dev>
In-Reply-To: <343822@nixpkgs.nixlore.dev>
References: <343822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343822#issuecomment-2367024514
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. It’s used by the Python 2 pytest, which is used by a bunch of other Python 2 packages. I assumed that removing it would break resholve, but surprisingly it doesn’t. Maybe it’s for GIMP plugins or something.

We can’t completely remove Python 2 before resholve is dealt with; I have a plan to get resholve off Python 2 and then remove Python 2 entirely, so I’m not as enthusiastic to remove this immediately as I otherwise might be.
