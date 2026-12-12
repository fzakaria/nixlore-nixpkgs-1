From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: 1.20.0 -> 1.20.1
Date: Sat, 12 Dec 2026 04:53:19 +0000
Message-ID: <601161.c7644805876@nixpkgs.nixlore.dev>
In-Reply-To: <601161@nixpkgs.nixlore.dev>
References: <601161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601161#issuecomment-7644805876
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601161 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.warp-lang.passthru.tests --package python3Packages.warp-lang.tests.cuda.cudaOnly --package python3Packages.warp-lang.tests.cuda.cudaWithLibmathDx`
Commit: `de111367b3064a90be345ef74360103fabc3eebd`

---
### `x86_64-linux`

  ✅ 3 tests built:

- python3Packages.warp-lang.tests.cuda.cudaWithLibmathDx
- python3Packages.warp-lang.passthru.tests.cpu
- python3Packages.warp-lang.tests.cuda.cudaOnly
