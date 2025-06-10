From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dfx: init at 0.27.0
Date: Tue, 10 Jun 2025 15:52:43 +0000
Message-ID: <415275.r2914158585@nixpkgs.nixlore.dev>
In-Reply-To: <415275@nixpkgs.nixlore.dev>
References: <415275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415275#pullrequestreview-2914158585
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem. LGTM for the most part. Waiting on the `nixpkgs-review-gha` though, ~which takes a long time nowadays since the nix installer from detsys seems to have gotten a CDN, which normally would be good but the "install nix" step now takes over 5 minutes... locally downloading from the same URL as CI does takes only 10 seconds...~

Edit: using cachix nix-install-action now
