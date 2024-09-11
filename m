From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: servo at 0-unstable-2024-09-09
Date: Wed, 11 Sep 2024 09:12:11 +0000
Message-ID: <337781.c2343088519@nixpkgs.nixlore.dev>
In-Reply-To: <337781@nixpkgs.nixlore.dev>
References: <337781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337781#issuecomment-2343088519
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 337781` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  :x: 1 package failed to build:

- servo

---
```
error: hash mismatch in fixed-output derivation '/nix/store/9djqjfpw3zrkr4s8wqqmmlah04n8wmfz-source.drv':
        likely URL: https://github.com/servo/servo/archive/938fd8c12fc2489303e12538d3e3585bd771141f.tar.gz
         specified: sha256-Z/LQC73v3It/yMFPbUN/PPW/mLYNoGKbAoDMTMKlfyA=
            got:    sha256-CrpEBFYd8Qd0rxSnT81IvtxxEuYG0jWGJeHISvxalyY=
```
