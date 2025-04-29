From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.meds: init at 0.4.1
Date: Tue, 29 Apr 2025 18:20:32 +0000
Message-ID: <402605.c2839811470@nixpkgs.nixlore.dev>
In-Reply-To: <402605@nixpkgs.nixlore.dev>
References: <402605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402605#issuecomment-2839811470
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Derivation looks good to me, not sure how to test this tho

Given this repo is basically a set of (typing + pyarrow) schemas, presumably safe to assume that pyarrow working fine + the unittests succeeding is enough?

I've also thought of packaging https://github.com/mmcdermott/MEDS_transforms (which is what I actually need) which would exercise `meds` more (and potentially require update to unstable) but wasn't sure if it was used enough to bother with vs maintaining locally?
