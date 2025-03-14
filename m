From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Show progress when downloading large files with `fetchurl()`
Date: Fri, 14 Mar 2025 12:21:06 +0000
Message-ID: <389794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389794
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When downloading large files with `fetchurl()` nixpkgs appears to hang. It shows the start of the download, but no progress afterwards.

This is bad UX - but I have no idea how to fix that. [I have added a bug report in lix for this](https://git.lix.systems/lix-project/lix/issues/737), where I learned that fetchurl is actually not `builtins.fetchurl()` but [instead a nixpkgs reimplementation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/default.nix).

Not sure how this can be solved, but it would be a big improvement to show download progress. Ideally with download speed and estimate to completion.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389794
