From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: completions for existing package `tmsu`
Date: Mon, 13 May 2024 13:11:27 +0000
Message-ID: <311301.c2107541685@nixpkgs.nixlore.dev>
In-Reply-To: <311301@nixpkgs.nixlore.dev>
References: <311301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311301#issuecomment-2107541685
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zsh completion is already included:

```
❯ tree result
result
├── bin
│   ├── mount.tmsu
│   ├── tmsu
│   ├── tmsu-fs-merge
│   ├── tmsu-fs-mv
│   └── tmsu-fs-rm
└── share
    ├── man
    │   └── man1
    │       └── tmsu.1.gz
    └── zsh
        └── site-functions
            └── _tmsu
```

bash completion was added upstream 3 years ago but the last version release (v0.7.5)  was 4 years ago, so it isn't part of any release yet. v0.8.0 is supposed to be the next release, but no idea when that will be.
