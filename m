From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-touch-detector - Remove opinionated --libnotify in systemd service unit
Date: Thu, 18 Jul 2024 14:32:10 +0000
Message-ID: <328095.r2186026335@nixpkgs.nixlore.dev>
In-Reply-To: <328095@nixpkgs.nixlore.dev>
References: <328095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328095#pullrequestreview-2186026335
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we even need to be installing the systemd service to `$out` anyway... Maybe we can just get rid of lines 26-29 entirely?

Also, we should add an option to the module to configure whether or not to use `--libnotify`:

https://github.com/NixOS/nixpkgs/blob/27d453cf9441a723251acb5d32409ad77384dc72/nixos/modules/programs/yubikey-touch-detector.nix#L6
