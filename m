From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] redis: 7.2.7 -> 7.4.2
Date: Tue, 22 Apr 2025 13:37:36 +0000
Message-ID: <399462.c2821363894@nixpkgs.nixlore.dev>
In-Reply-To: <399462@nixpkgs.nixlore.dev>
References: <399462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399462#issuecomment-2821363894
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the idea would be to drop redis and do `redis = valkey;` basically.
Btw, is valkey (still) a drop-in replacement? I.e. can I continue to use data dumped to disk?

Anyways, prior art: https://lists.archlinux.org/archives/list/arch-announce@lists.archlinux.org/thread/3XYVFXCBFJPEMLAOAGPRUPLJX7UQ3QB4/
regarding sspl: https://ssplisbad.com/

Keep in mind that SSPL is a non-free license, so there's no way around having to build Redis by yourself (instead of Hydra) from 7.4.

> Switching to a less maintained fork

Also, valkey is backed by the Linux foundation. What makes you think it's less maintained?

Anyways, CCing @berdario @globin
