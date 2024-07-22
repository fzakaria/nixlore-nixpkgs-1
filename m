From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.rect-mark: adopted by AndersonTorres
Date: Mon, 22 Jul 2024 22:23:42 +0000
Message-ID: <329248.r2192644030@nixpkgs.nixlore.dev>
In-Reply-To: <329248@nixpkgs.nixlore.dev>
References: <329248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329248#pullrequestreview-2192644030
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is a good thing to minimize diff.  I do not see much value in changing `rec` to the `let ... in self` pattern.  Could you remove this change?  In addition, since there is no policy about how to sort parameters, could you keep the position of `melpaBuild`?
