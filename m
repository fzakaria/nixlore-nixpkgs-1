From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix typo in build-image with -A given
Date: Fri, 25 Apr 2025 13:07:19 +0000
Message-ID: <401728.c2830384241@nixpkgs.nixlore.dev>
In-Reply-To: <401728@nixpkgs.nixlore.dev>
References: <401728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401728#issuecomment-2830384241
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I - and seemingly reviewers as well - only tested the other two options: flakes and a plain configuration.nix, but not a custom attrPath. The two concurrent python and shell implementations, nixos-rebuild and nixos-rebuild-ng, times 3 options to specify a nixos configuration means 6 code paths to test and we don't have automated tests yet.

To be completely honest we should just deprecate `nixos-rebuild`. I am waiting for the release cut for 25.05 to happen so I can switch `nixos-rebuild-ng` as the default and mark `nixos-rebuild` as deprecated.
