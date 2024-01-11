From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] ungoogled-chromium: 120.0.6099.199-1 -> 120.0.6099.216-1
Date: Thu, 11 Jan 2024 09:39:23 +0000
Message-ID: <280186.c1886724575@nixpkgs.nixlore.dev>
In-Reply-To: <280186@nixpkgs.nixlore.dev>
References: <280186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280186#issuecomment-1886724575
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 280186` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox

---
```bash
# git describe --abbrev=40
23.11-1876-g798cc7e508088460ec3243164a11043abf856f07

# nix-build nixos/tests/chromium.nix -A ungoogled
/nix/store/avg42wc61p24b688h0cni418rpqsb7q9-vm-test-run-chromium-ungoogled
```
