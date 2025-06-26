From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: fix CUDA build
Date: Thu, 26 Jun 2025 04:33:44 +0000
Message-ID: <419750.c3007017011@nixpkgs.nixlore.dev>
In-Reply-To: <419750@nixpkgs.nixlore.dev>
References: <419750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419750#issuecomment-3007017011
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419750 --extra-nixpkgs-config '{ cudaSupport = true; }' --package python3Packages.warp-lang.passthru.tests`
Commit: `96233a176d483c5b1f2dbdd553ad6922b8fce1fa`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python3Packages.warp-lang.passthru.tests.cpu
- python3Packages.warp-lang.passthru.tests.cuda.cudaOnly
- python3Packages.warp-lang.passthru.tests.cuda.cudaWithLibmathDx
