From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ungoogled-chromium: 138.0.7204.96-1 -> 138.0.7204.100-1
Date: Thu, 10 Jul 2025 22:03:44 +0000
Message-ID: <424168.c3059252112@nixpkgs.nixlore.dev>
In-Reply-To: <424168@nixpkgs.nixlore.dev>
References: <424168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424168#issuecomment-3059252112
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
# git log --oneline -n2
9947c2c90425 (HEAD) Merge d9b650734a23c7f81bfc5dd961410b29c9d4fe28 into a67f3dd5f7ea7e18d23ecf60ffe37322673bcf42
d9b650734a23 ungoogled-chromium: 138.0.7204.96-1 -> 138.0.7204.100-1

# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/40zmrvdaz53834d900firhln5qqnl9cb-vm-test-run-chromium-ungoogled
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 424168`
Commit: `d9b650734a23c7f81bfc5dd961410b29c9d4fe28`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf
