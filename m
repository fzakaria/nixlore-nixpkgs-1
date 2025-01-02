From: "will" <will@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Thu, 02 Jan 2025 19:32:58 +0000
Message-ID: <367229.c2568272265@nixpkgs.nixlore.dev>
In-Reply-To: <367229@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#issuecomment-2568272265
X-GitHub-Login: will
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, this branch built for me with no issues at all on my aarch64-darwin. I didnt do a full nixpkgs-review run, just `nix build "github:nixos/nixpkgs?ref=fish#fish"`


```
❯ nix build "github:nixos/nixpkgs?ref=fish#fish"
❯ result/bin/fish --version
fish, version 4.0b1
❯ result/bin/fish
❯ echo "whoo"
whoo
```
