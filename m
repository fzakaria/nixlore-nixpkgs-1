From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morphosis: init at 1.3
Date: Sun, 09 Jun 2024 10:22:08 +0000
Message-ID: <318199.c2156430309@nixpkgs.nixlore.dev>
In-Reply-To: <318199@nixpkgs.nixlore.dev>
References: <318199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318199#issuecomment-2156430309
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 318199` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- morphosis

Reason:
```
Package ‘webkitgtk-2.44.2+abi=6.0’ in /Users/matteo/.cache/nixpkgs-review/pr-318199-1/nixpkgs/pkgs/development/libraries/webkitgtk/default.nix:228 is marked as broken, refusing to evaluate.
```
It would be good to mark this as broken on Darwin
