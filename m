From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ungoogled-chromium: 137.0.7151.119-1 -> 138.0.7204.49-1
Date: Thu, 26 Jun 2025 23:29:40 +0000
Message-ID: <420305.c3010619070@nixpkgs.nixlore.dev>
In-Reply-To: <420305@nixpkgs.nixlore.dev>
References: <420305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420305#issuecomment-3010619070
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 420305`
Commit: `b25248d93daa94cb9f30a1d1d53473c72fd20449`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

~~~bash
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/q12dv46m2527cpvd3fz2jx3l2jawr95i-vm-test-run-chromium-ungoogled
~~~
