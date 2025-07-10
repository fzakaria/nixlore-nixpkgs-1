From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tree-sitter: 0.25.4 -> 0.25.6, update grammars
Date: Thu, 10 Jul 2025 08:23:48 +0000
Message-ID: <414233.c3056281422@nixpkgs.nixlore.dev>
In-Reply-To: <414233@nixpkgs.nixlore.dev>
References: <414233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414233#issuecomment-3056281422
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.tree-sitter` still remains [broken](https://hydra.nixos.org/build/301958318/nixlog/1/tail) on the current `staging-next` branch https://github.com/NixOS/nixpkgs/pull/422427
```
ValueError: Incompatible Language version 15. Must be between 13 and 14
```
