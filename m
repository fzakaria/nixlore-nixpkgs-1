From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-24.11] nodejs_22: 22.12.0 -> 22.13.1
Date: Wed, 22 Jan 2025 11:01:09 +0000
Message-ID: <375788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375788
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a9eac74572da24c4c1d670e1d69055c5603870d1 / PR https://github.com/NixOS/nixpkgs/pull/371908)

N.B.: this is not targeting `staging` because https://github.com/NixOS/nixpkgs/commit/1e99bcac6f2b2bb2caee862c34976474280ea924 has not landed on 24.11, so it shouldn't cause any mass rebuild

---
GitHub: https://github.com/NixOS/nixpkgs/pull/375788
base-commit: ba21689a4501e8f61578a6872578d281db5c177a
