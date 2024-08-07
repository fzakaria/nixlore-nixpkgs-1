From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwe-client-cli: init at 0.3.2
Date: Wed, 07 Aug 2024 10:15:07 +0000
Message-ID: <332936.c2273120882@nixpkgs.nixlore.dev>
In-Reply-To: <332936@nixpkgs.nixlore.dev>
References: <332936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332936#issuecomment-2273120882
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello there. Can you help me? I don't understand what's wrong with formatting.

Recently, Nixpkgs/NixOS has adopted a standardised formatting for `.nix` files. You can achieve this formatting by making `pkgs.nixfmt-rfc-style` available in a `nix-shell`, and running `nixfmt /path/to/files/to/be/formatted`.

Check the *Syntax* section of the [Contributing to Nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#syntax) file for more information.
