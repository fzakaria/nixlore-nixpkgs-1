From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Wed, 11 Dec 2024 21:10:10 +0000
Message-ID: <357053.c2537191509@nixpkgs.nixlore.dev>
In-Reply-To: <357053@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#issuecomment-2537191509
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm fine with bumping `minver.nix` to say 2.15 myself, but with the fallback it sounds like it's not needed anymore, which is even better :D

Well, I added the fallback back in, because I didn't expect to get consensus on bumping to 2.15. I do think it's better not to rely on the fallback, because it requires us to think about this issue every time we need to load structured attrs again. There are still at least two open TODOs, that I couldn't figure out in this PR, yet - and I already find it very confusing to work around those nix bugs all the time. So I'd very much prefer not having to do that, if possible.
