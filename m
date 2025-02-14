From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: 0-unstable-2024-12-05 -> 0-unstable-2025-02-12
Date: Fri, 14 Feb 2025 23:16:53 +0000
Message-ID: <364142.c2660448203@nixpkgs.nixlore.dev>
In-Reply-To: <364142@nixpkgs.nixlore.dev>
References: <364142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364142#issuecomment-2660448203
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has merged more new commits, ssh changes and a bump to nix 2.26, I'm going to merge this now so other users can get the nix-eval-jobs changes and do the new commits in the next update. (https://github.com/NixOS/nixpkgs/pull/382171)

These changes have now been running on hydra.nixos.org and hydra.nix-community.org for a couple of days without issues but both of them are also running additional commits that are well tested but haven't landed in master.
