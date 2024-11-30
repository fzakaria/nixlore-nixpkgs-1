From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gerrit: 3.10.2 -> 3.10.3
Date: Sat, 30 Nov 2024 21:25:00 +0000
Message-ID: <359389.c2509390208@nixpkgs.nixlore.dev>
In-Reply-To: <359389@nixpkgs.nixlore.dev>
References: <359389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359389#issuecomment-2509390208
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The upstream patch notes contain quite a few more changes than I'd be comfortable backporting but otherwise this LGTM.

What exactly? It's a point release. I can't see anything that has a lot of impact. Also, I'm very sure that there will be another point release in the future fixing security issues, which also will include the changes from 3.10.3. We can't just skip that.

Edit: Created the backport. If anyone is comfortable enough, please submit it.
