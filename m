From: "claha" <claha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/glances: init
Date: Wed, 30 Oct 2024 20:29:53 +0000
Message-ID: <303320.c2448310242@nixpkgs.nixlore.dev>
In-Reply-To: <303320@nixpkgs.nixlore.dev>
References: <303320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303320#issuecomment-2448310242
X-GitHub-Login: claha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please add `nixosTests` to `glances` derivation?

To make sure I do the right thing. Add `passthru.tests...` to https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/system/glances/default.nix ?
