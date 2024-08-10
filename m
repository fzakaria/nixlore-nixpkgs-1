From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.80.0 breaks some packages
Date: Sat, 10 Aug 2024 12:57:06 +0000
Message-ID: <332957.c2281611096@nixpkgs.nixlore.dev>
In-Reply-To: <332957@nixpkgs.nixlore.dev>
References: <332957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2281611096
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> staging-next does have a binary cache. The whole point of it is that it's where we build packages in advance so they're available in master. This means that, at any given time, it probably doesn't have everything cached, but you'll very rarely be doing world rebuilds with staging-next.

Oh. I've had bad experiences with staging(not-next) in the past but I guess that was just bad timing.
I could test the fix with "just" 5G of artifacts fetched from the cache, thanks.

(I stand by my argument that it could be much easier to develop/test fixes for less involved folk, but I made my point and there's no point in spamming everyone so I won't reply here any further)
