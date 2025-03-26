From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-language-server: add fhs version
Date: Wed, 26 Mar 2025 01:40:04 +0000
Message-ID: <393260.c2753029547@nixpkgs.nixlore.dev>
In-Reply-To: <393260@nixpkgs.nixlore.dev>
References: <393260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393260#issuecomment-2753029547
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running both commands on my system via my own flake, not this PR:
```text
../flake ❄ ❯ nix run .#copilot-language-server --impure -- --version
1.290.0

../flake ❄ ❯ nix run .#copilot-language-server-fhs --impure -- --version
1.290.0
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 393260`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- copilot-language-server-fhs
