From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pynitrokey: 0.4.47 -> 0.4.49
Date: Thu, 25 Jul 2024 20:02:39 +0000
Message-ID: <328197.c2251301114@nixpkgs.nixlore.dev>
In-Reply-To: <328197@nixpkgs.nixlore.dev>
References: <328197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328197#issuecomment-2251301114
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because the nixpkgs-review nix-shell environment includes both the py312 and py311 environment variables, running pynitrokey with `env -i` prefixed works as intended
