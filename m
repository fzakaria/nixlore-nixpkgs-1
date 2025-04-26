From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: allow fetching unaccepted changes if the URL is stable
Date: Sat, 26 Apr 2025 10:39:33 +0000
Message-ID: <401863.c2832025597@nixpkgs.nixlore.dev>
In-Reply-To: <401863@nixpkgs.nixlore.dev>
References: <401863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401863#issuecomment-2832025597
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The common case (GitHub) does GC such commits

Hmm, @eclairevoyant claimed otherwise in https://github.com/NixOS/nixpkgs/issues/400873#issuecomment-2822189747. The only official statement from GH I found is [this blog post](https://github.blog/engineering/architecture-optimization/scaling-gits-garbage-collection/) where they state:

> Normally, we don’t remove any unreachable data from repositories. But occasionally we do, usually to remove sensitive data, like passwords or SSH keys from your repository’s history.

So I think that GH commits could be considered safe.
