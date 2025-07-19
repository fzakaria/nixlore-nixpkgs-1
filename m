From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libxml2: split to multiple versions, init libxml2_13, add patch for 5 CVEs
Date: Sat, 19 Jul 2025 07:39:17 +0000
Message-ID: <421740.c3092011664@nixpkgs.nixlore.dev>
In-Reply-To: <421740@nixpkgs.nixlore.dev>
References: <421740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421740#issuecomment-3092011664
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there is any blockers, and i would merge if i could. Though this does need to go through staging, and staging people are aware of this PR. It'll likely be picked up for next cycle, though that cycle will have to wait ~2 weeks going by current schedule (current staging-next is running, 25.05 will be after that). Doesn't mean this can't be merged earlier though. In fact, i believe it should be merged soon, so the backport of the CVE fixes can be picked into the 25.05 cycle.
