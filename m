From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.packagesFromDirectoryRecursive: mark directories with `recurseIntoAttrs`
Date: Mon, 30 Dec 2024 19:02:22 +0000
Message-ID: <369421.c2565821280@nixpkgs.nixlore.dev>
In-Reply-To: <369421@nixpkgs.nixlore.dev>
References: <369421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369421#issuecomment-2565821280
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't this break everyone's usage of `packagesFromDirectoryRecursive`?

By “this,” do you mean applying `recurseIntoAttrs` when recursing into a directory?
Note that only the last 3 commits are specific to this PR; everything else is from #359984, which quite-deliberately does not change the default behaviour at all.

> I love how simple and useful that function is, but adding a bunch of scope-related inputs seems counter-intuitive for most use cases. Couldn't this be a separate `lib` function instead of breaking `packagesFromDirectoryRecursive`?

The scope-related machinery is optional, and not used by default; there might be a misunderstanding rather anything “breaking.”
