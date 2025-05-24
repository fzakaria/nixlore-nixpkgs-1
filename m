From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildNpmPackage: suggest to try npm-lockfile-fix
Date: Sat, 24 May 2025 13:25:08 +0000
Message-ID: <410517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410517
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've experienced the issue where NPM doesn't add the `resolved` and `integrity` keys to `package-lock.json`, and as such the upstream lockfile isn't directly suitable for use with `fetchNpmDeps`.

I'm suggesting that the error message below is modified to add a suggestion to try npm-lockfile-fix.

https://github.com/NixOS/nixpkgs/blob/427334394f6d3c4c30d574a8431adfc2f17f2caa/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh#L92-L100

https://github.com/NixOS/nixpkgs/blob/9a4eaf1b615f74f197c97b06c81f6d5aba7a85e9/pkgs/by-name/su/super-productivity/package.nix#L18-L27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410517
