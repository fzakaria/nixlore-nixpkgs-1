From: "anstylian" <anstylian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leo-lang: init at 3.4.0
Date: Thu, 30 Jan 2025 23:15:43 +0000
Message-ID: <378105.c2625862875@nixpkgs.nixlore.dev>
In-Reply-To: <378105@nixpkgs.nixlore.dev>
References: <378105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378105#issuecomment-2625862875
X-GitHub-Login: anstylian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leo has this update subcommand, that I assume should be handled differently in the case, of nix. How should we handle it?
```
leo update --help
Update the Leo CLI

Usage: leo update [OPTIONS]

Options:
  -d                 Print additional information for debugging
  -l, --list         Lists all available versions of Leo
  -q, --quiet        Suppress outputs to terminal
      --path <PATH>  Path to Leo program root folder
      --home <HOME>  Path to aleo program registry
  -h, --help         Print help
  ```
