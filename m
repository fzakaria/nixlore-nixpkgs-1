From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] en-croissant: init at 0.9.2
Date: Sat, 24 Feb 2024 05:00:49 +0000
Message-ID: <271493.c1962255108@nixpkgs.nixlore.dev>
In-Reply-To: <271493@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493#issuecomment-1962255108
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build --nix-path nixpkgs=/home/kirillvr/.cache/nixpkgs-review/pr-271493-1/nixpkgs nixpkgs-overlays=/tmp/tmpxdr1gzfs --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/kirillvr/.cache/nixpkgs-review/pr-271493-1/build.nix
error: hash mismatch in fixed-output derivation '/nix/store/nn0lnxdkia0b6dlp4rvnyilygkfqv249-en-croissant-pnpm-deps-0.9.2.drv':
         specified: sha256-Q1VyEUFeUrcyGkMDl360839QHfzSbbWthqj6akYaP+k=
            got:    sha256-FFVkz/oSXJPB03lCkysGTSkrpdvEly15Y7JTrGKPp/I=
error: 1 dependencies of derivation '/nix/store/n8941dkgx0ds5cai9d86vyjnlivg2c4a-en-croissant-0.9.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3cfvb5qn8dfcz0fmy6qhn2aaw40y4hnf-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/271493

1 package failed to build:
en-croissant

error: build log of '/nix/store/n8941dkgx0ds5cai9d86vyjnlivg2c4a-en-croissant-0.9.2.drv^*' is not available
error: build log of '/nix/store/njn6hg4g2y3r346aca7dby5j6xfi5r2n-en-croissant-0.9.2' is not available
```

@lcscosta are you able to diff old FOD and current ?
