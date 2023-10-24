From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish error when ``programs.fish.vendor.config.enable = true``
Date: Tue, 24 Oct 2023 15:23:16 +0000
Message-ID: <261777.c1777474735@nixpkgs.nixlore.dev>
In-Reply-To: <261777@nixpkgs.nixlore.dev>
References: <261777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261777#issuecomment-1777474735
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @simonbcn Just wait for #261778 backported to unstable, but I didn't see the backport PR.

A backport should not be needed, since 23.05 is still on fzf 0.40 which should not be affected. Only unstable was affected.
