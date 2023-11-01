From: "tretinha" <tretinha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bashtop v0.9.25
Date: Wed, 01 Nov 2023 23:09:40 +0000
Message-ID: <264894.c1789813195@nixpkgs.nixlore.dev>
In-Reply-To: <264894@nixpkgs.nixlore.dev>
References: <264894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264894#issuecomment-1789813195
X-GitHub-Login: tretinha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 [IogaMaster](https://github.com/IogaMaster): I built it locally with
 ```
 nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'
 ```
 Generating:
 ```
 $ tree /nix/store/009hrdqnxdadbzjwyikj8dw5pq0m2nf4-bashtop-0.9.25
/nix/store/009hrdqnxdadbzjwyikj8dw5pq0m2nf4-bashtop-0.9.25
├── bin
│   └── bashtop
└── share
    └── doc
        └── bashtop
            └── README.md

5 directories, 2 files
```
Is that enough or should I build it differently? Thanks!
