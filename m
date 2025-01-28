From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Add Limine as boot option
Date: Tue, 28 Jan 2025 21:48:10 +0000
Message-ID: <333655.c2620124496@nixpkgs.nixlore.dev>
In-Reply-To: <333655@nixpkgs.nixlore.dev>
References: <333655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333655#issuecomment-2620124496
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hardest part about adding a new bootloader to NixOS is the builder script, which is really only hard because you need to read `/nix/var/nix/profiles/system*` in order to find the generations to make available. Past that it basically comes down to parsing JSON and then translating it into the bootloader's config format.
