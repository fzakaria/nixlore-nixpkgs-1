From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: fix build Darwin builds on staging-next
Date: Wed, 08 Nov 2023 05:45:46 +0000
Message-ID: <265935.c1801131773@nixpkgs.nixlore.dev>
In-Reply-To: <265935@nixpkgs.nixlore.dev>
References: <265935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265935#issuecomment-1801131773
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: I think it’s due to the way `NIX_CFLAGS_COMPILE` was changed.

It's due to this:

- https://github.com/NixOS/nixpkgs/pull/265935#discussion_r1386007319

I still don't understand why that was deleted if this emergency PR is just trying to fix Darwin.
