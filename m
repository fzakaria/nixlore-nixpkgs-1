From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Sun, 08 Sep 2024 20:39:15 +0000
Message-ID: <338264.c2336817651@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2336817651
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg failed on aarch64-linux https://github.com/NixOS/nixpkgs/pull/338264/checks?check_run_id=29843898664
```
Running phase: installPhase
error: hash mismatch in fixed-output derivation '/nix/store/3qkg9gsd23m4cxc6hyh0rsbb67k2b26a-bazel_deps.drv':
         specified: sha256-xW+KZIsOGrDV7WIcg/elHpFEmfs1TfFky3bVqCdWr9k=
            got:    sha256-aimcCcnkghet0FWikJFL/JtkSGCAAB4MpSlZeIRbemM=
```
