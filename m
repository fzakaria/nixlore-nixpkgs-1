From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-23.11] systemd: 254.3 -> 254.6
Date: Wed, 29 Nov 2023 17:20:18 +0000
Message-ID: <268917.c1832375357@nixpkgs.nixlore.dev>
In-Reply-To: <268917@nixpkgs.nixlore.dev>
References: <268917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268917#issuecomment-1832375357
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `mkosi`, as it patches systemd and that fails now.  Maintainers: @malt3, @katexochen
https://hydra.nixos.org/build/242577615/nixlog/2/tail
