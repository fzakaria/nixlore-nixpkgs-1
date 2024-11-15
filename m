From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: add `flattenAttrs` function
Date: Fri, 15 Nov 2024 15:29:40 +0000
Message-ID: <354874.c2479172248@nixpkgs.nixlore.dev>
In-Reply-To: <354874@nixpkgs.nixlore.dev>
References: <354874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354874#issuecomment-2479172248
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a lot of time to work on these things, but I've put my analysis and thoughts in https://github.com/NixOS/nixpkgs/issues/237776#issuecomment-2479157084

I agree that these ideas have simmered for plenty of time, and it would be good to make some decisions. I hope what I described works for that. I'm trying to balance it such that we don't bloat the library more than needed, because there's a real human cost to that as well. That's not very fun, but I think we can make progress on this now. Just see the linked comment, I guess.
