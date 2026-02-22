From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sun, 22 Feb 2026 23:14:36 +0000
Message-ID: <376299.c3941891947@nixpkgs.nixlore.dev>
In-Reply-To: <376299@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#issuecomment-3941891947
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The FODs produced are not reproducible. The build fails if you do not have the FOD as it reports a different hash.

For this I have the check with other apps that use bun and see if it's globally producing `.npm` files. Personally someone had a [solution here](https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2756512338), but I don't like the use of the arbitrary & seems malicious dd command personally, unless it's okay to use it for this case so I have asked @winterqt to review it, before I go ahead and add it.

There is also some known issues I am trying to fix before this like in the configHook it's not unpacking the tar correctly.
