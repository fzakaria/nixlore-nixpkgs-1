From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] ente-auth: 4.0.2 -> 4.1.6
Date: Thu, 19 Dec 2024 12:22:34 +0000
Message-ID: <366513.c2553666037@nixpkgs.nixlore.dev>
In-Reply-To: <366513@nixpkgs.nixlore.dev>
References: <366513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366513#issuecomment-2553666037
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing `cherry-pick-check` results from #363174 not having been backported to 24.11 (which I included in the update commit as part of the conflict resolution) and no release notes being added as 24.11 will keep the backwards compatible `ente_auth` alias. ~~I'll backport 4b01903967ca7371b06af27ce2f0444f10d5b28c specifically as well but~~ the release notes part will keep failing, which should not be a blocker for this PR.

Edit: It probably does not make much sense to backport 4b01903967ca7371b06af27ce2f0444f10d5b28c in isolation, so I instead kept the xdg-user-dirs wrapper in the conflict-resolved update commit.
