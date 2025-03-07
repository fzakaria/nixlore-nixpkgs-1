From: "garry-cairns" <garry-cairns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] emacs: add a patch to fix upstream bug#63288 and bug#76523
Date: Fri, 07 Mar 2025 19:41:44 +0000
Message-ID: <387815.c2707266357@nixpkgs.nixlore.dev>
In-Reply-To: <387815@nixpkgs.nixlore.dev>
References: <387815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387815#issuecomment-2707266357
X-GitHub-Login: garry-cairns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the expectation that anyone running from nixos-24.11 should be clear of this now? If so I'm still seeing the exact same issue with [this config](https://gitlab.com/garry-cairns/nixos-config/-/blob/master/emacs.nix?ref_type=heads), which I don't think is doing anything egregious.
