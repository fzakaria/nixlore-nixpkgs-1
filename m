From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Tue, 01 Apr 2025 13:31:48 +0000
Message-ID: <395160.r2732688302@nixpkgs.nixlore.dev>
In-Reply-To: <395160@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#pullrequestreview-2732688302
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work, code looks very lean.
I think your `flatten` approach might have a performance benefit vs a recursive `fold` as well.

This also related to https://github.com/NixOS/nixpkgs/issues/237776

Lgtm change overall. But needs testing and documentation.

I would give it a bit of time to let @roberth and @infinisil think about this as well.
