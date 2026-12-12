From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: modernize libmathdx
Date: Sat, 12 Dec 2026 09:00:19 +0000
Message-ID: <594904.c7648773748@nixpkgs.nixlore.dev>
In-Reply-To: <594904@nixpkgs.nixlore.dev>
References: <594904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594904#issuecomment-7648773748
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594904 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.warp-lang.tests.cuda.cudaWithLibmathDx --package python3Packages.warp-lang.tests.cuda.cudaOnly --package python3Packages.warp-lang.passthru.tests`
Commit: `6bc37f168f7dd36d53c29cedaa68ae3e2ab641c1`

---
### `x86_64-linux`

  ✅ 3 tests built:

- python3Packages.warp-lang.passthru.tests.cpu
- python3Packages.warp-lang.tests.cuda.cudaOnly
- python3Packages.warp-lang.tests.cuda.cudaWithLibmathDx
