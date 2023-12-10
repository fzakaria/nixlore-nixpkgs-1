From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-device: remove warning about mdadm
Date: Sun, 10 Dec 2023 12:26:49 +0000
Message-ID: <273308.c1848950882@nixpkgs.nixlore.dev>
In-Reply-To: <273308@nixpkgs.nixlore.dev>
References: <273308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273308#issuecomment-1848950882
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the mdadm stuff has been a bit of a mixed blessing recently and test coverage is quite low.

Please test your changes (we have a check list for that) and also help against future regressions by adding it to e.g. [nixos/modules/installer/cd-dvd/installation-cd-base.nix](https://github.com/NixOS/nixpkgs/blob/0d8a9b0e113a3af077a823fc932d7eada776565e/nixos/modules/installer/cd-dvd/installation-cd-base.nix#L15) or [nixos/tests/installer.nix](https://github.com/NixOS/nixpkgs/blob/0d8a9b0e113a3af077a823fc932d7eada776565e/nixos/tests/installer.nix#L458)
