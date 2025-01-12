From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] niri: 0.1.10.1 -> 25.01
Date: Sun, 12 Jan 2025 09:10:53 +0000
Message-ID: <373116.c2585652644@nixpkgs.nixlore.dev>
In-Reply-To: <373116@nixpkgs.nixlore.dev>
References: <373116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373116#issuecomment-2585652644
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @getchoo does this meet backport criteria?

I think so? The criteria includes, for instance:

> - Version updates which include new functionality (but no breaking changes)

And this version doesn't contain breaking changes. It's only new functionality (and it's got a fairly big bit of functionality too: floating, which a *lot* of users have been wanting for a long time). I think that warrants a backport.
