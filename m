From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beeper: fix post extract commands and prevent updates
Date: Fri, 25 Apr 2025 13:14:33 +0000
Message-ID: <401415.c2830401858@nixpkgs.nixlore.dev>
In-Reply-To: <401415@nixpkgs.nixlore.dev>
References: <401415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401415#issuecomment-2830401858
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is passing src manually to passthru ok?
I made `nix-shell maintainers/scripts/update.nix --argstr package beeper` work this way.
Otherwise I would prefer a solution without nix-update, but for me this seems to be the cleanest way.
