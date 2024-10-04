From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-24.05] redis: 7.2.4 -> 7.2.6
Date: Fri, 04 Oct 2024 15:16:53 +0000
Message-ID: <346435.c2393941149@nixpkgs.nixlore.dev>
In-Reply-To: <346435@nixpkgs.nixlore.dev>
References: <346435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346435#issuecomment-2393941149
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you cherry-pick the two bumps? (including 7.2.4 → 7.2.5)

Should be `git cherry-pick -x 19e30cb9633c693c129bd669f4d24928a2289070 74aa519ba2d5a49a17fe2667884975df7cc75726`
