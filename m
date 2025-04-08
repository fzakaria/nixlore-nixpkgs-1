From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harbor-cli: 0.0.3 -> 0.0.4
Date: Tue, 08 Apr 2025 22:10:06 +0000
Message-ID: <397105.c2787768937@nixpkgs.nixlore.dev>
In-Reply-To: <397105@nixpkgs.nixlore.dev>
References: <397105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397105#issuecomment-2787768937
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/n45766ckq4k5471d26y8rcvmrfzhfnb7-harbor-cli-0.0.4
├── bin
│   ├── doc
│   ├── harbor
│   └── man-docs
└── share
    ├── bash-completion
    │   └── completions
    │       └── harbor.bash
    ├── fish
    │   └── vendor_completions.d
    │       └── harbor.fish
    └── zsh
        └── site-functions
            └── _harbor
```

We shouldn't build the `doc` and `man-docs` binaries.
