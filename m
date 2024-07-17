From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/xdg/*: disable by default
Date: Wed, 17 Jul 2024 11:59:12 +0000
Message-ID: <327703.c2233145805@nixpkgs.nixlore.dev>
In-Reply-To: <327703@nixpkgs.nixlore.dev>
References: <327703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327703#issuecomment-2233145805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't this already addressed with the minimal profile?

Which is unsuitable for servers because of things like https://github.com/NixOS/nixpkgs/blob/d9a71b5511a54ebdabdfec841b310c1102d83e30/nixos/modules/profiles/minimal.nix#L34

It only really works for containers.

> Also if this PR merges, we need to check all the wayland compositors.

yeah... sigh
