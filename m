From: "fangpenlin" <fangpenlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.beanhub-import: 0.3.4 -> 1.0.0
Date: Thu, 05 Sep 2024 04:04:37 +0000
Message-ID: <338420.c2330552828@nixpkgs.nixlore.dev>
In-Reply-To: <338420@nixpkgs.nixlore.dev>
References: <338420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338420#issuecomment-2330552828
X-GitHub-Login: fangpenlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium there's a newer version (1.0.1) of beanhub-import https://pypi.org/project/beanhub-import/

and it should work with a new release of beanhub-cli

https://pypi.org/project/beanhub-cli/

but yeah, if we only upgrade beanhub-import, it will break beanhub-cli. I am not familiar with how nixpkgs bot works, I was hoping it will detect a new version beanhub-import and then detect a new version of beanhub-cli soon, so that even if this one gets merged, we might be able to merge the latest version of the both packages.

However, if that's not the case and the unstable branch get a new cut, yes, it will break cli pkg. So I assume in that case, it would be better for me to create a new PR to include update for both packages in two commits instead of letting the bot doing the update?

If so, I will close this PR and create a new one.
