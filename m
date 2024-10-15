From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Fix broken `-I` option
Date: Tue, 15 Oct 2024 21:51:22 +0000
Message-ID: <348886.c2415229638@nixpkgs.nixlore.dev>
In-Reply-To: <348886@nixpkgs.nixlore.dev>
References: <348886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348886#issuecomment-2415229638
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use `nixos-rebuild -I` on one of my systems and this fix works for me. Even if this only fixes the immediate regression from #341402 two days ago, without addressing a separate longer-term problem, it’s still worth merging.
