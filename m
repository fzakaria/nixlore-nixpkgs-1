From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracker: 3.7.1 -> 3.7.2
Date: Thu, 25 Apr 2024 21:17:34 +0000
Message-ID: <306855.c2078191945@nixpkgs.nixlore.dev>
In-Reply-To: <306855@nixpkgs.nixlore.dev>
References: <306855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306855#issuecomment-2078191945
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't need to go via staging, and should be done in tandem with tracker-miners ideally - it's not that many rebuilds. I think in this case it would not be entirely inappropriate to land this in staging-next (to follow on from the other gnome updates), or merge into master directly after that is merged.
