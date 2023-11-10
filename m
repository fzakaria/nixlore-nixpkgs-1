From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx: 1.8.2 -> 2.0.0
Date: Fri, 10 Nov 2023 13:43:05 +0000
Message-ID: <266262.c1805755460@nixpkgs.nixlore.dev>
In-Reply-To: <266262@nixpkgs.nixlore.dev>
References: <266262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266262#issuecomment-1805755460
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: it's just not recognizing my `LANG=C.UTF-8`

And the command outputs also looks strange

```
./result/bin/apx --help
apx.description

Usage:
  apx [command]

Available Commands:
  completion  Generate the autocompletion script for the specified shell
  help        Help about any command
  pkgmanagers pkgmanagers.description
  stacks      stacks.description
  subsystems  subsystems.description

Flags:
  -h, --help      help for apx
  -v, --version   version for apx

Use "apx [command] --help" for more information about a command.
```

Notice all the placeholders.
