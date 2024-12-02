From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/{gnome,pantheon,cinnamon,budgie}: Standardize notExcluded
Date: Mon, 02 Dec 2024 13:11:35 +0000
Message-ID: <360817.c2511505713@nixpkgs.nixlore.dev>
In-Reply-To: <360817@nixpkgs.nixlore.dev>
References: <360817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360817#issuecomment-2511505713
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixosTests.cinnamon` is a good way to test regressions I think as we have `programs.gnome-terminal.enable = mkDefault (notExcluded pkgs.gnome-terminal);` in the module and we have the `Open GNOME Terminal` subtest. But the test does not eval for me yet (and looks like it is no longer "notExcluded") :-)

@ofborg test cinnamon
