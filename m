From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: 1.7.2.post1 -> 1.8.0
Date: Fri, 04 Jul 2025 04:53:06 +0000
Message-ID: <422104.c3034515952@nixpkgs.nixlore.dev>
In-Reply-To: <422104@nixpkgs.nixlore.dev>
References: <422104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422104#issuecomment-3034515952
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422104 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.warp-lang.passthru.tests`
Commit: `d023d684cd0116c8ebeafdf067c316ca6671f98c`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python3Packages.warp-lang.passthru.tests.cpu
- python3Packages.warp-lang.passthru.tests.cuda.cudaOnly
- python3Packages.warp-lang.passthru.tests.cuda.cudaWithLibmathDx
