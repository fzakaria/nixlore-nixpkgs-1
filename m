From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fedimintd: init services
Date: Thu, 03 Oct 2024 18:34:18 +0000
Message-ID: <322815.c2392070767@nixpkgs.nixlore.dev>
In-Reply-To: <322815@nixpkgs.nixlore.dev>
References: <322815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322815#issuecomment-2392070767
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix run nixpkgs#nixfmt-rfc-style nixos/modules/services/networking/fedimintd.nix` did it. I thought I was already using `nixfmt-rfc-style` the first time it failed, so I confused myself believing I need to use the classic one.
