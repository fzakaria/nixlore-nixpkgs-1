From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgbm: "undefined variable libgbm" after a nix flake update
Date: Sat, 22 Mar 2025 09:45:52 +0000
Message-ID: <392049.c2745183587@nixpkgs.nixlore.dev>
In-Reply-To: <392049@nixpkgs.nixlore.dev>
References: <392049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392049#issuecomment-2745183587
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is some sort of external flake. 24.11 doesn't have a separate libgbm package, so the flake needs to account for that.
