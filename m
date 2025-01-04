From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-bazel-package: added rm of extra local folders for toolchain configuration in latest bazel versions.
Date: Sat, 04 Jan 2025 12:14:30 +0000
Message-ID: <370242.r2530728752@nixpkgs.nixlore.dev>
In-Reply-To: <370242@nixpkgs.nixlore.dev>
References: <370242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370242#pullrequestreview-2530728752
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks @lromor , this works great and solves the problem of unstable fixed derivations due to leaking of /nix/store paths.

(ready to submit after the aarch64 hashes are known. Or maybe they are not different anymore after the volatile parts are not in the derivation anymore ?)

Reviewed-by: hzeller <hzeller@users.noreply.github.com>
