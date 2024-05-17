From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-features-manager: init at 0.8.0
Date: Fri, 17 May 2024 15:37:10 +0000
Message-ID: <312464.c2117866133@nixpkgs.nixlore.dev>
In-Reply-To: <312464@nixpkgs.nixlore.dev>
References: <312464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312464#issuecomment-2117866133
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix build .#material-symbols
> tree result/
 result
└──  bin
   └──  cargo-features
```
```
./result/bin/cargo-features help                                                                                                                                 0.005s 
Usage: cargo <COMMAND>

Commands:
  features  A tui tool to enable/disable & prune dependency features
  help      Print this message or the help of the given subcommand(s)

Options:
  -h, --help  Print help
```
