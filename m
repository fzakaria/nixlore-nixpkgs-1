From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ci/check-cherry-picks: fail without proper cherry-pick
Date: Wed, 28 May 2025 19:38:33 +0000
Message-ID: <411709.c2917413412@nixpkgs.nixlore.dev>
In-Reply-To: <411709@nixpkgs.nixlore.dev>
References: <411709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411709#issuecomment-2917413412
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that a failing check feels wrong here and a comment would be better.

This could also block enabling "require status checks to pass".

---

Tangent:

In rulesets you can choose which status checks are required, however IIRC that's not the case with old school branch protection.

If we ever wanted to enable GitHub merge queues, I believe that'd _currently_ require using branch protection instead of rulesets.
