From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set home directory parent tree permissions to 0755
Date: Thu, 04 Jul 2024 21:08:25 +0000
Message-ID: <324618.r2159498578@nixpkgs.nixlore.dev>
In-Reply-To: <324618@nixpkgs.nixlore.dev>
References: <324618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324618#pullrequestreview-2159498578
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, makes sense to me.

I guess there might be some cases where the home directory is part of some service-specific directory tree where 700 might be desirable but 755 is probably more suitable in more commonly.

Could you also please squash the two commits since the second one is just a fixup, and include the reasoning in the commit message so that it is easily accessible with `git blame` and in case GitHub is unavailable?
