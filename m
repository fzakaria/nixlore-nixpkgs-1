From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: 19.2.0 -> 19.2.1
Date: Thu, 27 Feb 2025 17:11:31 +0000
Message-ID: <381075.c2688596334@nixpkgs.nixlore.dev>
In-Reply-To: <381075@nixpkgs.nixlore.dev>
References: <381075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381075#issuecomment-2688596334
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just got back from a longer absence and I'll see if I can test this in the near future.

Excellent, let me know once you got a chance to test, on 24.11 is also good!

> Since this is a patch version I assume there are plans to backport this to 24.11?

@benaryorg No opinion on that so far; generally NixOS policies allow it, and the Ceph release notes mention no special steps necessary for that upgrade, so we could do it. But Ceph is usually very data critical for people, so if anybody objects, we can also choose to not backport it.

> Go ahead if you want to.

See PR #385596
