From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchCargoVendor: support other registries
Date: Tue, 28 Jan 2025 13:36:53 +0000
Message-ID: <377558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377558
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is already a [TODO](https://github.com/NixOS/nixpkgs/blob/2231700dd28720e946d30dd22631c5246d927832/pkgs/build-support/rust/fetch-cargo-vendor-util.py#L59-L66) item created by the author of `fetchCargoVendor` (@TomaSajt).  This issue is to track its implementation.

My network connection to crates.io is not good.  As a result, all my 6 attempts to build https://github.com/NixOS/nixpkgs/pull/377551 failed[^1].  If fetchCargoVendor supports other registries, I can use many fast mirrors of crates.io.

[^1]: They were stuck at something like this forever: `kanata> Fetching https://crates.io/api/v1/crates/windows-sys/0.52.0/download -> tarballs/windows-sys-0.52.0.tar.gz
[1/0/3 built] building kanata-1.7.0-vendor-staging (buildPhase)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377558
