From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] await: 1.0.1 -> 1.0.2
Date: Fri, 02 Aug 2024 20:35:18 +0000
Message-ID: <331751.c2266113260@nixpkgs.nixlore.dev>
In-Reply-To: <331751@nixpkgs.nixlore.dev>
References: <331751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331751#issuecomment-2266113260
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shell completion file names are wrong.

Apologies! Should be good now:

    result/share/
        ├── bash-completion
        │   └── completions
        │       └── await.bash
        ├── doc
        │   └── await
        │       └── README.md
        ├── fish
        │   └── vendor_completions.d
        │       └── await.fish
        ├── licenses
        │   └── await
        │       └── LICENSE
        └── zsh
            └── site-functions
                └── _await
