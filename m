From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: unconditional systemd-journald-audit.socket
Date: Sun, 18 May 2025 20:27:31 +0000
Message-ID: <408085.c2889194843@nixpkgs.nixlore.dev>
In-Reply-To: <408085@nixpkgs.nixlore.dev>
References: <408085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408085#issuecomment-2889194843
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You mind adding a test similar to #384924 that makes sure the unit isn't running in containers?

Shamelessly cherry-picked the commit fixing the tests in general, then copied most of the new tests from that commit (adding a co-authored-by) and added it into the main commit.
Also rebased on master.
Tests passed before rebase just fine, but after rebase it's building the kernel because Hydra hasn't caught up yet, so that'll take a bit.
