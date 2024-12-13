From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] ungoogled-chromium: 131.0.6778.108-1 -> 131.0.6778.139-1
Date: Fri, 13 Dec 2024 00:29:34 +0000
Message-ID: <364637.c2540279369@nixpkgs.nixlore.dev>
In-Reply-To: <364637@nixpkgs.nixlore.dev>
References: <364637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364637#issuecomment-2540279369
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 364637`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox

~~~bash
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/k8rr7zqc00z5vxwixnhvxrrvlkl94wgc-vm-test-run-chromium-ungoogled
~~~
