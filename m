From: "edgar-vincent" <edgar-vincent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 1.2.7 -> 1.4.0
Date: Tue, 11 Mar 2025 15:20:52 +0000
Message-ID: <387599.c2714741173@nixpkgs.nixlore.dev>
In-Reply-To: <387599@nixpkgs.nixlore.dev>
References: <387599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387599#issuecomment-2714741173
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then perhaps this comment https://github.com/K900/nixpkgs/blob/c63e1d1dafd34f47f93e15c52f83fbf1528b16ba/nixos/modules/services/desktops/pipewire/pipewire.nix#L362 should be reworded?

Naive question, but if the `systemWide` and `pulse.enable` module options are set to `true`, shouldn't the pipewire-pulse system service be enabled?
