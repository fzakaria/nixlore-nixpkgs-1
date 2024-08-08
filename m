From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Minor LLVM improvements
Date: Thu, 08 Aug 2024 17:48:23 +0000
Message-ID: <333146.c2276355788@nixpkgs.nixlore.dev>
In-Reply-To: <333146@nixpkgs.nixlore.dev>
References: <333146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333146#issuecomment-2276355788
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you ought to only recurseIntoAttrs for 16+. Building old compilers isn't a good use of hydra and unlikely to be relevant for humans.

I don't know specifically how to do that, but if it's as simple as switching between lib.id and lib.recurseIntoAttrs, that seems a good idea.
