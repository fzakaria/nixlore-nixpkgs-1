From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-test: 0.19.1-revision12 -> 0.19.1-revision13
Date: Sat, 15 Feb 2025 08:33:41 +0000
Message-ID: <382234.r2619356756@nixpkgs.nixlore.dev>
In-Reply-To: <382234@nixpkgs.nixlore.dev>
References: <382234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382234#pullrequestreview-2619356756
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on x86_64 Linux:

```
--------- Impacted packages on 'x86_64-linux' ---------
1 package updated:
elmPackages.elm-test (0.19.1-revision12 → 0.19.1-revision13)


$ nix build --file /nix/store/p38j0qdlqi2f2c2kmsqwy0i3ll11mvp1-nixpkgs-review-3.0.1/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/marek/.cache/nixpkgs-review/pr-382234/nixpkgs nixpkgs-overlays=/tmp/nix-shell-2165270-0/tmp9agprytq' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/marek/.cache/nixpkgs-review/pr-382234/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-2165270-0/tmp5r6j5na7.nix --argstr attrs-path /home/marek/.cache/nixpkgs-review/pr-382234/attrs.nix --max-jobs=1
error: unrecognised flag '--max-jobs=1'
Try 'nix --help' for more information.

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/382234

--------- Report for 'x86_64-linux' ---------
1 package failed to build:
elmPackages.elm-test

error: build log of '/nix/store/35l10gqb9108f8ahldzgyh9lvfzr2hs6-elm-test-0.19.1-revision13.drv^*' is not available
error: build log of '/nix/store/56fkcf7g5miqr24add34y2n56qkggb4p-elm-test-0.19.1-revision13' is not available
```
