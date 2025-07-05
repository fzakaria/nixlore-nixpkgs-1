From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: installShellFiles when cross compiling
Date: Sat, 05 Jul 2025 12:10:00 +0000
Message-ID: <422602.c3038847747@nixpkgs.nixlore.dev>
In-Reply-To: <422602@nixpkgs.nixlore.dev>
References: <422602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422602#issuecomment-3038847747
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ tree $(nix build -f . pkgsCross.aarch64-multiplatform.dprint --print-out-paths --no-link)
/nix/store/cf8mjizmdpq6lx9l6vfi1ngfl9m3jsnf-dprint-aarch64-unknown-linux-gnu-0.50.0
├── bin
│   └── dprint
└── share
    ├── bash-completion
    │   └── completions
    │       └── dprint.bash
    ├── fish
    │   └── vendor_completions.d
    │       └── dprint.fish
    └── zsh
        └── site-functions
            └── _dprint

9 directories, 4 files
```
