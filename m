From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Fri, 13 Sep 2024 11:44:10 +0000
Message-ID: <335342.c2348760035@nixpkgs.nixlore.dev>
In-Reply-To: <335342@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#issuecomment-2348760035
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   * does not apply when hacking on Nixpkgs itself; the new CLI has never been fast enough for that in my opinion; would recommend `nix-build`, though we are making progress on this

FWIW I’ve found `nix build -f . …` to be fine when hacking on Nixpkgs; no need to go back to the old UX to avoid flake copying for Nixpkgs work. (Not intended as a rebuttal to anything you’ve said.)
