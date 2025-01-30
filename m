From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] ungoogled-chromium: 132.0.6834.110-1 -> 132.0.6834.159-1
Date: Thu, 30 Jan 2025 14:12:37 +0000
Message-ID: <377935.c2624627047@nixpkgs.nixlore.dev>
In-Reply-To: <377935@nixpkgs.nixlore.dev>
References: <377935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377935#issuecomment-2624627047
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 377935`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

~~~bash
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/0yn0rypzb7gylwlg2dbyc2z21alzzsl8-vm-test-run-chromium-ungoogled
~~~
