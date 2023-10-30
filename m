From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hylafaxplus: fix with new `libtiff_4_5`
Date: Mon, 30 Oct 2023 19:42:45 +0000
Message-ID: <264226.c1785921434@nixpkgs.nixlore.dev>
In-Reply-To: <264226@nixpkgs.nixlore.dev>
References: <264226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264226#issuecomment-1785921434
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you point to how you identified the CVEs' corresponding patches? It's not obvious to me, and it would be nice to have them in 23.05.

It does concern me a bit re-introducing these with no `knownVulnerabilities` marker. Upstream is dropping them AFAIK because it considers them unfixable. Their removal also means that libtiff upstream aren't going to issue any more CVEs for the tools (who knows if they have already received more such reports?). So it feels a _little_ like solving a house-fire by unplugging the smoke alarm.
