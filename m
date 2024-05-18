From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] WIP: Many xtensor stack updates
Date: Sat, 18 May 2024 21:33:03 +0000
Message-ID: <312745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312745
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Updates for `xsimd`, `xtensor`, and `python3Packages.xtensor-python`. All of these packages had patches that disabled tests that failed on Darwin and other platforms. This PR is dedicated to use ofborg to test these updates. Eventually a different PR will be opened against `staging`, with the WIP commits removed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/312745
base-commit: 8ee3dcb13c44ec3d72c338a504b08669a0e832f4
