From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing completion for crane package
Date: Mon, 23 Jun 2025 17:45:02 +0000
Message-ID: <310606.c2997341502@nixpkgs.nixlore.dev>
In-Reply-To: <310606@nixpkgs.nixlore.dev>
References: <310606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310606#issuecomment-2997341502
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, should we change `outputs` somehow? When I `nix build github:nixos/nixpkgs#go-containerregistry` I get the following.

```
result
├── bin
│   ├── crane -> /nix/store/gap8lddzsinipk0lfjg4sxgahkp3wxsr-go-containerregistry-0.20.6-crane/bin/crane
│   └── gcrane -> /nix/store/fbgv94yh8mxnzp47vi52dzwvr7b3j5g3-go-containerregistry-0.20.6-gcrane/bin/gcrane
└── share
    ├── bash-completion
    │   └── completions
    │       ├── crane.bash
    │       └── gcrane.bash
    ├── fish
    │   └── vendor_completions.d
    │       ├── crane.fish
    │       └── gcrane.fish
    └── zsh
        └── site-functions
            ├── _crane
            └── _gcrane
```

and indeed for `crane` I get:

```
result-crane/
└── bin
    └── crane
```
