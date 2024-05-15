From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] izrss: init at 0.0.5
Date: Wed, 15 May 2024 09:15:44 +0000
Message-ID: <311889.c2111994440@nixpkgs.nixlore.dev>
In-Reply-To: <311889@nixpkgs.nixlore.dev>
References: <311889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311889#issuecomment-2111994440
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix build .#izrss
> tree result/
 result
└──  bin
   └──  izrss
```
```
./result/bin/izrss --help                                                                                                                                        0.004s 
NAME:
   izrss - Read your favorite news stories from the terminal

USAGE:
   izrss [global options] command [command options]

VERSION:
   unstable

AUTHOR:
   Isabel Roses <isabel@isabelroses.com>

COMMANDS:
   help, h  Shows a list of commands or help for one command

GLOBAL OPTIONS:
   --help, -h     show help
   --version, -v  print the version

CUSTOMIZATION:
    You can customise the colours using "GLAMOUR_STYLE" for a good example see https://github.com/catppuccin/glamour⏎ ```
