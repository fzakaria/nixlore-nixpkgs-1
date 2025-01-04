From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: fix FileHashes
Date: Sat, 04 Jan 2025 01:39:06 +0000
Message-ID: <367241.c2569992953@nixpkgs.nixlore.dev>
In-Reply-To: <367241@nixpkgs.nixlore.dev>
References: <367241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367241#issuecomment-2569992953
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news, I figured out how to fix the binary cache test in https://github.com/NixOS/nixpkgs/pull/370773. I'll add you both as reviewers.

The test passes both without this change and with it. I'm a bit confused since the old behavior definitely looks wrong, but it seems not to affect the usage of the cache. I'd be curious how you noticed this problem @ryantrinkle, is there some scenario where it causes a problem?

In any case this LGTM.
