From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] await: 1.0.1 -> 1.0.2
Date: Fri, 02 Aug 2024 19:26:46 +0000
Message-ID: <331751.c2266014636@nixpkgs.nixlore.dev>
In-Reply-To: <331751@nixpkgs.nixlore.dev>
References: <331751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331751#issuecomment-2266014636
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shell completion file names are wrong.
```
result/share/
├── bash-completion
│   └── completions
│       └── autocomplete.bash
├── doc
│   └── await
│       └── README.md
├── fish
│   └── vendor_completions.d
│       └── autocomplete.fish
├── licenses
│   └── await
│       └── LICENSE
└── zsh
    └── site-functions
        └── _autocomplete
```
