From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 1.129.0 -> 1.130.3
Date: Thu, 27 Mar 2025 12:55:03 +0000
Message-ID: <393108.c2757936858@nixpkgs.nixlore.dev>
In-Reply-To: <393108@nixpkgs.nixlore.dev>
References: <393108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393108#issuecomment-2757936858
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my passthru tests hang every time I try to run them:

```
$ nix build --file /nix/store/wyrz9irhdpcqn9lnalzdyx10blf8xs35-nixpkgs-review-3.1.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/tebriel/.cache/nixpkgs-review/pr-393108-3/nixpkgs nixpkgs-overlays=/tmp/tmpstsp5pqk' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/tebriel/.cache/nixpkgs-review/pr-393108-3/nixpkgs --argstr nixpkgs-config-path /tmp/tmp9hjmc5sl.nix --argstr attrs-path /home/tebriel/.cache/nixpkgs-review/pr-393108-3/attrs.nix
[1/0/13 built] building python3.12-albumentations-2.0.5 (pytestCheckPhase): tests/test_transforms.py ............................................... [
```
