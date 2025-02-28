From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] xsnow: 3.4.4 -> 3.7.9, use wrapGAppsHook3
Date: Fri, 28 Feb 2025 00:04:52 +0000
Message-ID: <383655.c2689385765@nixpkgs.nixlore.dev>
In-Reply-To: <383655@nixpkgs.nixlore.dev>
References: <383655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383655#issuecomment-2689385765
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > current package in 24.11 is broken
> 
> Not for me - it built fine for all 4 systems. To the contrary of this PR, which only builds on x86_64-linux and fails on the other 3 platforms.

it builds but its an unwrapped gtk app (wont run)  

(also huh i assume sth else broke it, ill take a look at it bit later)
