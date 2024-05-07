From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.filedate: init at 3.0
Date: Tue, 07 May 2024 18:40:17 +0000
Message-ID: <309885.c2099076942@nixpkgs.nixlore.dev>
In-Reply-To: <309885@nixpkgs.nixlore.dev>
References: <309885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309885#issuecomment-2099076942
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for the quick turnaround on a review. Suggestions have been updated/committed.

No problem, glad to help! I would recommend that you use the package `nixfmt-rfc-style` in the future to automatically format your package and, at the same time, comply with RFC 0166

You can do that by running `nix-shell -p nixfmt-rfc-style --run "nixfmt <path>` or, [if you have the experimental commands enabled](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix), you can run `nix run nixpkgs#nixfmt-rfc-style -- <path>` instead
