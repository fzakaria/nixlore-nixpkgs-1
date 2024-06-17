From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dae: add missing subcommand `trace`
Date: Mon, 17 Jun 2024 02:12:55 +0000
Message-ID: <320321.c2172046104@nixpkgs.nixlore.dev>
In-Reply-To: <320321@nixpkgs.nixlore.dev>
References: <320321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320321#issuecomment-2172046104
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you explain in detail (preferably in the commit message) what is the reason for this change?

This will build the `trace` command which was added few weeks ago.
```
> ./dae -h
dae is a high-performance transparent proxy solution.

Usage:
  dae [command]

Available Commands:
  export      To export some information for UI developers.
  help        Help about any command
  honk        Let dae call for you.
  reload      To reload config file without interrupt connections.
  run         To run dae in the foreground.
  suspend     To suspend dae. This command puts dae into no-load state. Recover it by 'dae reload'.
  trace       To trace traffic
  validate    To validate dae config.

Flags:
  -h, --help      help for dae
  -v, --version   version for dae

Use "dae [command] --help" for more information about a command.
```

`-tag=trace` will be added when `make dae` and release, but lacks in nixpkgs' packaging before.
