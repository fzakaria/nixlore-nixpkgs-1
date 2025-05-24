From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Nelson
Date: Sat, 24 May 2025 15:27:45 +0000
Message-ID: <410436.c2906891796@nixpkgs.nixlore.dev>
In-Reply-To: <410436@nixpkgs.nixlore.dev>
References: <410436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410436#issuecomment-2906891796
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is mostly a question of maintainability. If you believe the overlap of Nix users in Darwin and Linux and your users is big enough to warrant an addition to Nixpkgs, then feel free to open a PR to add the Nelson programs and maintain it whenever you release new updates.

My main concern was the package request itself; we removed the template to reduce the amount of packages added simply to resolve a request by people who don't really care about the package they've added, leading to more unmaintained software in the tree. If you packaged and maintained your software in-tree, I don't think anyone would be against it.
