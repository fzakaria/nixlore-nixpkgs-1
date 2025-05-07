From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.thinc: 9.1.1 -> 8.3.6, revert fixes python3Packages.spacy
Date: Wed, 07 May 2025 10:48:46 +0000
Message-ID: <404881.c2858092807@nixpkgs.nixlore.dev>
In-Reply-To: <404881@nixpkgs.nixlore.dev>
References: <404881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404881#issuecomment-2858092807
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @natsukium for these precisions.

I assumed that other packages depended on `thinc`, but apparently that is not the case.

```shell
grep -rl 'thinc' pkgs/
pkgs/applications/editors/vim/plugins/generated.nix
pkgs/applications/editors/vim/plugins/vim-plugin-names
pkgs/development/python-modules/spacy/default.nix
pkgs/development/python-modules/thinc/default.nix
pkgs/top-level/python-packages.nix
```

I will therefore update this branch accordingly.
