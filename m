From: "Jan-Koll" <Jan-Koll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/hyprland:_bump_of_nixpkgs_causes_`error:_=E2=80=98mkI?= =?utf-8?q?f=E2=80=99_called_with_a_non-Boolean_condition`?=
Date: Thu, 24 Apr 2025 21:42:45 +0000
Message-ID: <400287.c2828925523@nixpkgs.nixlore.dev>
In-Reply-To: <400287@nixpkgs.nixlore.dev>
References: <400287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400287#issuecomment-2828925523
X-GitHub-Login: Jan-Koll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @guttermonk: You can track when the PR hits the different branches here: https://nixpk.gs/pr-tracker.html?pr=400957

The PR seems to be merged now in nixos-24.11. After a `nix flake update` and `nixos-rebuild switch` the error was resolved for me.
