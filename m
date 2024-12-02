From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/{gnome,pantheon,cinnamon,budgie}: Standardize notExcluded
Date: Mon, 02 Dec 2024 23:28:21 +0000
Message-ID: <360817.c2513188824@nixpkgs.nixlore.dev>
In-Reply-To: <360817@nixpkgs.nixlore.dev>
References: <360817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360817#issuecomment-2513188824
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and looks like it is no longer "notExcluded"

Ugh, to be clear, `nixosTests.cinnamon` now fails with `machine # -bash: line 1: gnome-terminal: command not found`. `notExcluded` really means "not **included** in excludePackages" :joy:

@ofborg test cinnamon
