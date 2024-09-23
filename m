From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Hardened Kernel updates for 2024-09-22
Date: Mon, 23 Sep 2024 09:18:07 +0000
Message-ID: <343751.c2367652019@nixpkgs.nixlore.dev>
In-Reply-To: <343751@nixpkgs.nixlore.dev>
References: <343751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343751#issuecomment-2367652019
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue I see with marking those as broken is that you always have to maintain that list of broken things and for me hardened kernel is something, very few people want (and they know that most of the stuff doesn't build anyways), so I wouldn't want to invest too much time into that.

OTOH it would obviously save Hydra from scheduling builds that are known to fail.

What I'm wondering is: how many kernel modules to actually build for hardened? Perhaps it's easier to go the other way round and mark everything as broken except for the N things that actually build.
