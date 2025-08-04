From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Mon, 04 Aug 2025 06:48:11 +0000
Message-ID: <411958.c3149344364@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3149344364
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait... this always gives `available: 0 nodes ()`?

Same here.

> Isn't postgresql supposed to be using numactl for that?

No idea.

> That's even weirder given that we should've "seen" the same in our sandboxed builds, but it still was broken only for me?

Yeah it's odd that I get the same result, but the check phase passes for me, but not for you.
