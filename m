From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixpkgs.config.allowUnfree = true` noop after rebuild when `nix.channel.enable = false`
Date: Fri, 15 Nov 2024 21:02:29 +0000
Message-ID: <356209.c2479918032@nixpkgs.nixlore.dev>
In-Reply-To: <356209@nixpkgs.nixlore.dev>
References: <356209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356209#issuecomment-2479918032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs.config.allowUnfree = true`

is only meant for the nixpkgs used inside the nixos configuration. It is not honored by nix-shell. Please read the entire error message to have all options available. Feel free to improve the message with a PR.
