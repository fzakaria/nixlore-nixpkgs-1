From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ungoogled-chromium: 137.0.7151.103-1 -> 137.0.7151.119-1
Date: Sat, 21 Jun 2025 00:09:06 +0000
Message-ID: <418582.c2993176710@nixpkgs.nixlore.dev>
In-Reply-To: <418582@nixpkgs.nixlore.dev>
References: <418582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418582#issuecomment-2993176710
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 418582`
Commit: `6d11baba5e768bf1b6a5e72d1865958a961804f0`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

~~~bash
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/sfcqf3iw3j11a1kfki7jx9ydl44kpqi3-vm-test-run-chromium-ungoogled
~~~
