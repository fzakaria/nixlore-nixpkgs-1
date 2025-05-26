From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Mon, 26 May 2025 08:50:11 +0000
Message-ID: <385143.c2908995815@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2908995815
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This looks very useful, thank you!

While true, I have changed my mind on merging this, due to second order effects I did not previously consider.

This may be a fork in the road. We could either
a. Normalize desyncs. Package maintenance does not change or degrades over time
b. Improve our processes and prevent build failures.

Of course the effect may be less pronounced, but we should prefer the latter.
