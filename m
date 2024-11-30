From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: make sure to copy the new closure when doing test or build
Date: Sat, 30 Nov 2024 17:50:31 +0000
Message-ID: <360491.r2470997595@nixpkgs.nixlore.dev>
In-Reply-To: <360491@nixpkgs.nixlore.dev>
References: <360491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360491#pullrequestreview-2470997595
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`--target-host` was not supposed to work with `test` or `build` and is being removed in the next PR: https://github.com/NixOS/nixpkgs/pull/360215.

It is not that we can't make it work, but right now it doesn't in `nixos-rebuild` and I don't want to add new features to `nixos-rebuild-ng` (yet). So this is probably something that needs to be redone later.
