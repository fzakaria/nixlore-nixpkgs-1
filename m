From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Tue, 14 Jan 2025 11:40:38 +0000
Message-ID: <373563.rc1914680614@nixpkgs.nixlore.dev>
In-Reply-To: <373563.rc1914615202@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.rc1914615202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1914680614
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

> I plan to do a nixpkgs-review pr` when things settle, and see how many changes follow.

Well, `nixpkgs-review` directly pulls the evaluation rebuilds from GitHub. So, if the GitHub action has labeled the PR with the `2501-5000 rebuilds` tag, it will be the same in `nixpkgs-review`.

Why are so many packages depending on `web3.py` ?
