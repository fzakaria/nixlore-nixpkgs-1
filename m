From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fennel-ls: 0.1.0 -> 0.1.2
Date: Tue, 14 May 2024 20:26:11 +0000
Message-ID: <311737.c2111082020@nixpkgs.nixlore.dev>
In-Reply-To: <311737@nixpkgs.nixlore.dev>
References: <311737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311737#issuecomment-2111082020
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix build .#fennel-ls
> tree result/
 result
└──  bin
   └──  fennel-ls
```

Tested also with:

```
./result/bin/fennel-ls --check /path/to/file.fnl
```
