From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: fix the install script
Date: Fri, 14 Mar 2025 23:13:15 +0000
Message-ID: <389899.c2725983572@nixpkgs.nixlore.dev>
In-Reply-To: <389899@nixpkgs.nixlore.dev>
References: <389899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389899#issuecomment-2725983572
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It wasn't strictly the branch from the PR, but applying the patch to the specific revision of nixpkgs in my lock file made it seemingly work perfectly. I messed up some style settings, but those are purely cosmetic.

This doesn't affect `additionalFiles`, but that's less of a blocker for me (so long as the version copied by systemd-boot lingers).
