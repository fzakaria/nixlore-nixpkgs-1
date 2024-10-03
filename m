From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fedimintd: init services
Date: Thu, 03 Oct 2024 18:25:58 +0000
Message-ID: <322815.c2392053908@nixpkgs.nixlore.dev>
In-Reply-To: <322815@nixpkgs.nixlore.dev>
References: <322815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322815#issuecomment-2392053908
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm running nix run nixpkgs#nixfmt nixos/modules/services/networking/fedimintd.nix, and it doesn't make any changes anymore, so why is nixfmt-check step not like me?

I believe `nixpkgs#nixfmt` still refers to the old formatter (aliased to `nixfmt-classic`). Try using the `nixfmt` executable from the `nixfmt-rfc-style` package, maybe manually via `nix shell nixpkgs#nixfmt-rfc-style`
