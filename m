From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] no-broken-symlinks: fail on links to /build
Date: Wed, 11 Jun 2025 18:25:33 +0000
Message-ID: <411775.r2918279165@nixpkgs.nixlore.dev>
In-Reply-To: <411775@nixpkgs.nixlore.dev>
References: <411775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411775#pullrequestreview-2918279165
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I missed this -- thank you for this fix!

Would it be possible to update the doc/release notes to indicate that it checks `TMPDIR` rather than just `/build`, and a note that the build dir is typically (Always? Not sure!) rooted at `TMPDIR`?
