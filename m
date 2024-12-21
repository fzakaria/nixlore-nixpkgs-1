From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: run using @r-ryantm
Date: Sat, 21 Dec 2024 01:23:10 +0000
Message-ID: <364758.c2557936537@nixpkgs.nixlore.dev>
In-Reply-To: <364758@nixpkgs.nixlore.dev>
References: <364758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364758#issuecomment-2557936537
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://nixpkgs-update-logs.nix-community.org/vimPluginsUpdater/2024-12-20.log
> Package version did not change.

It ran but it got caught on a check that was added to `nixpkgs-update` to prevent lockfile only updates. I'll add an exemption and try to run it again.
