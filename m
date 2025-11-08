From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: 2.6.0 -> 2.6.6; add darwin support; modernize
Date: Sat, 08 Nov 2025 12:37:49 +0000
Message-ID: <332358.r3438315775@nixpkgs.nixlore.dev>
In-Reply-To: <332358@nixpkgs.nixlore.dev>
References: <332358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332358#pullrequestreview-3438315775
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM overall, thanks!
Please squash your commits. I think that having a single `vcv-rack: 2.6.0 -> 2.6.6` would be fine.
If you prefer, you could also have three (cleanup, add darwin support and update).
But 11 is a bit too many for this patch.
