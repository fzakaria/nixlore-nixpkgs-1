From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.buildEnv: support extending NIX_PYTHONPATH
Date: Sun, 11 Aug 2024 14:59:46 +0000
Message-ID: <261801.c2282788688@nixpkgs.nixlore.dev>
In-Reply-To: <261801@nixpkgs.nixlore.dev>
References: <261801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261801#issuecomment-2282788688
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's why this cannot go in. It is `set` *on purpose*. 

The `NIX_PYTHONPATH` is an internal implementation, it is not meant to be exposed. Users can just set the regular `PYTHONPATH` if they wish to do so.
