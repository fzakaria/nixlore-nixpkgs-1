From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottom: command not found
Date: Tue, 05 Dec 2023 11:18:48 +0000
Message-ID: <272234.c1840548968@nixpkgs.nixlore.dev>
In-Reply-To: <272234@nixpkgs.nixlore.dev>
References: <272234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272234#issuecomment-1840548968
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the command name is btm
https://github.com/ClementTsang/bottom#usage
(nifty looking tool)
```console
> tree $(nix-build --no-link '<nixpkgs>' -A bottom )
/nix/store/0cw7rkwvji1qxy7z16gv7fdl6qwdskfm-bottom-0.9.6
├── bin
│   └── btm
└── share
    ├── bash-completion
    │   └── completions
    │       └── btm.bash
    ├── fish
    │   └── vendor_completions.d
    │       └── btm.fish
    ├── man
    │   └── man1
    │       └── btm.1.gz
    └── zsh
        └── site-functions
            └── _btm

11 directories, 5 files
```
