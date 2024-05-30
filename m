From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: 2.18 -> 2.22
Date: Thu, 30 May 2024 13:16:21 +0000
Message-ID: <315262.c2139536207@nixpkgs.nixlore.dev>
In-Reply-To: <315262@nixpkgs.nixlore.dev>
References: <315262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315262#issuecomment-2139536207
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also [broke](https://hydra.nixos.org/build/261759584/nixlog/1/tail) `devenv`, a nixpkgs-unstable channel blocker.  Now this PR is reverted, so it's not urgent, but I expect the update will be retried eventually.  /cc maintainers: @domenkozar, @drupol
