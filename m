From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchCargoVendor tries to change into non-existent directory
Date: Thu, 30 Jan 2025 14:18:46 +0000
Message-ID: <377986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377986
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, when trying to convert samply:

```
samply-0.12.0-vendor-staging> Fetching https://crates.io/api/v1/crates/windows_x86_64_gnullvm/0.52.4/download -> tarballs/windows_x86_64_gnullvm-0.52.4.tar.gz
samply-0.12.0-vendor-staging> Fetching https://crates.io/api/v1/crates/windows-targets/0.52.4/download -> tarballs/windows-targets-0.52.4.tar.gz
samply-0.12.0-vendor-staging> Fetching https://crates.io/api/v1/crates/windows_x86_64_msvc/0.48.5/download -> tarballs/windows_x86_64_msvc-0.48.5.tar.gz
samply-0.12.0-vendor-staging> Fetching https://crates.io/api/v1/crates/windows_x86_64_msvc/0.52.4/download -> tarballs/windows_x86_64_msvc-0.52.4.tar.gz
samply-0.12.0-vendor-staging> /nix/store/gilkdymmqfhmz8yp8d0lbkns5l4fyppk-stdenv-linux/setup: line 228: pushd: samply-0.12.0-vendor-staging/linux-perf-data: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377986
