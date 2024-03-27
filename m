From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dbf: fix build on Darwin
Date: Wed, 27 Mar 2024 00:47:47 +0000
Message-ID: <298070.c2021722303@nixpkgs.nixlore.dev>
In-Reply-To: <298070@nixpkgs.nixlore.dev>
References: <298070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298070#issuecomment-2021722303
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Tbh, I think the actual logic is wrong, rather than just the test. I tried to grok the code but it was a bit much for me not being familiar with what it’s trying to achieve. I opened [an upstream issue](https://github.com/ethanfurman/dbf/issues/48).

If I could skip the test with args rather than a patch, I would, but afaik that’s not possible with the builtin unittest lib.

I’ve updated to mention the comment and address above comment.
