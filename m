From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-alerts: init at 0.6.0
Date: Thu, 25 Jul 2024 04:18:24 +0000
Message-ID: <329812.c2249347266@nixpkgs.nixlore.dev>
In-Reply-To: <329812@nixpkgs.nixlore.dev>
References: <329812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329812#issuecomment-2249347266
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The result of `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`

` $nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/brian/.cache/nixpkgs-review/rev-9d5f0e521ee51394548b3aebfa9c93df058a4a62/nixpkgs nixpkgs-overlays=/tmp/tmp6uzbw0m1 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta`
1 package added:
mdbook-alerts (init at 0.6.0)

`$ nix build --file /nix/store/fg7dh6aandk5iy5hmfr5n6n8nqggsr93-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/brian/.cache/nixpkgs-review/rev-9d5f0e521ee51394548b3aebfa9c93df058a4a62/nixpkgs nixpkgs-overlays=/tmp/tmp6uzbw0m1' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/brian/.cache/nixpkgs-review/rev-9d5f0e521ee51394548b3aebfa9c93df058a4a62/nixpkgs --argstr nixpkgs-config-path /tmp/tmp47zsli_7.nix --argstr attrs-path /home/brian/.cache/nixpkgs-review/rev-9d5f0e521ee51394548b3aebfa9c93df058a4a62/attrs.nix`
1 package built:
mdbook-alerts
