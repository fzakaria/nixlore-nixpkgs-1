From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dunst: init module
Date: Sun, 11 May 2025 15:50:07 +0000
Message-ID: <387511.c2869950689@nixpkgs.nixlore.dev>
In-Reply-To: <387511@nixpkgs.nixlore.dev>
References: <387511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387511#issuecomment-2869950689
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [kills dunst whenever the config changes](https://github.com/nix-community/home-manager/blob/12e26a74e5eb1a31e13daaa08858689e25ebd449/modules/services/dunst.nix#L202-L204).

`dunstctl reload` now exists: https://github.com/dunst-project/dunst/pull/1350
it is broken on wayland, but fixed with this now merged PR: https://github.com/dunst-project/dunst/pull/1458

Should probably use that over killing it.
