From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Agda 2.6.4 updates
Date: Wed, 25 Oct 2023 11:56:59 +0000
Message-ID: <262814.c1779106772@nixpkgs.nixlore.dev>
In-Reply-To: <262814@nixpkgs.nixlore.dev>
References: <262814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262814#issuecomment-1779106772
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah ok, I see your point. So we mark them broken and try to fix them while `haskell-updates` is stabilized. So it is always in a mergeable state and `haskell-updates` is not delayed. That's a good process.

Then I think the only thing left to do is ping maintainers for the broken packages.

CC @laMudri  @ryanorendorff
