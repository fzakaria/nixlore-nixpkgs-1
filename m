From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpodder2go: init at 0.2.0
Date: Fri, 02 Aug 2024 03:25:22 +0000
Message-ID: <331658.c2264442310@nixpkgs.nixlore.dev>
In-Reply-To: <331658@nixpkgs.nixlore.dev>
References: <331658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331658#issuecomment-2264442310
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Run `nix-shell -p nixfmt-rfc-style` and use `nixfmt` to format the file.

No, it should be just `nix-shell` followed by `nixfmt <filename>`, so that we get the exact version of nixfmt that CI is using
