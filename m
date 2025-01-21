From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.11] sunshine: 0.23.1 -> 2025.118.151840
Date: Tue, 21 Jan 2025 13:25:37 +0000
Message-ID: <375532.c2604731939@nixpkgs.nixlore.dev>
In-Reply-To: <375532@nixpkgs.nixlore.dev>
References: <375532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375532#issuecomment-2604731939
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, cherry-pick-check fails because I had to add the `boost = boost186;` override to `all-packages.nix` as NixOS 24.11 defaults to Boost 1.81 and sunshine 2025.118.151840 only supports Boost 1.86.

Also, the interim Boost 1.86 compatibility commit was left-out as it only cherry-picked a commit patch already included in 2025.118.151840. The patch was removed by the original update PR.
