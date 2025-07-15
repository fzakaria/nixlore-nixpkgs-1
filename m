From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: make aliases supported for 2 years/4 releases
Date: Tue, 15 Jul 2025 21:23:14 +0000
Message-ID: <414656.c3075732800@nixpkgs.nixlore.dev>
In-Reply-To: <414656@nixpkgs.nixlore.dev>
References: <414656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414656#issuecomment-3075732800
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm definitely in favor of a more clear-cut timeline for this. Ideally there would also be a corresponding timeline to remove throws too but that would expand the scope of this PR.

I propose we keep throws for an additional two years, to prevent the case where someone bumps nixpkgs ahead by two+ years then running into horrible to diagnose issues due to some package having been dropped then replaced by something different using the same name.
