From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGitHub: re-fetch upon version changes
Date: Sun, 10 Mar 2024 18:05:48 +0000
Message-ID: <294068.c1987312924@nixpkgs.nixlore.dev>
In-Reply-To: <294068@nixpkgs.nixlore.dev>
References: <294068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294068#issuecomment-1987312924
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running `nix-build --arg pkgs import ./. {} ./lib/tests/release.nix`  locally on my laptop. There are chances of failure caused by network issue during source fetching, and this PR changes a bunch of FOD out path, implying a whole lot of re-fetches. It takes multiple re-running to fetch all of them when the network connection is less than ideal.
