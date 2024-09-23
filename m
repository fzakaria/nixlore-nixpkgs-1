From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: 0.3.21 -> 0.3.28
Date: Mon, 23 Sep 2024 20:18:47 +0000
Message-ID: <343205.c2369294015@nixpkgs.nixlore.dev>
In-Reply-To: <343205@nixpkgs.nixlore.dev>
References: <343205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343205#issuecomment-2369294015
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR built for me:

```
username hostname …/nixpkgs  master ✓ ⏱ 1m13s 
✗  nix shell github:drupol/nixpkgs/bump/open-webui/0-3-22#open-webui
username hostname …/nixpkgs  master ✓ 
➜  whereis open-webui        
open-webui: /nix/store/dj5zp23rrds3vzbxasssqb94h1vavpkg-open-webui-0.3.23/bin/open-webui
username hostname …/nixpkgs  master ✓ 
➜  open-webui --help

 Usage: open-webui [OPTIONS] COMMAND [ARGS]...

╭─ Options ────────────────────────────────────────────────────────────────────────────────────────────────────────╮
│ --install-completion          Install completion for the current shell.                                          │
│ --show-completion             Show completion for the current shell, to copy it or customize the installation.   │
│ --help                        Show this message and exit.                                                        │
╰──────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯
╭─ Commands ───────────────────────────────────────────────────────────────────────────────────────────────────────╮
│ dev                                                                                                              │
│ serve                                                                                                            │
╰──────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯

```
