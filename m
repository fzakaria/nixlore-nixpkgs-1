From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bilibili: refactor
Date: Mon, 02 Sep 2024 13:51:46 +0000
Message-ID: <332733.c2324811009@nixpkgs.nixlore.dev>
In-Reply-To: <332733@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733#issuecomment-2324811009
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some button can't be clicked in electron 31. It's ok in electron_29. Let's switch to this temporily.

Ideally, this package will eventually track the unpinned `electron` once again. Pinning dependencies cause a bunch of issues when dropping said pinned versions in the future.
