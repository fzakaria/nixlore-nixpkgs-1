From: "clushie" <clushie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kubectl-ktop is packaged twice
Date: Thu, 16 Jan 2025 12:58:19 +0000
Message-ID: <374297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374297
X-GitHub-Login: clushie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two competing packages for `ktop` and `kubectl-ktop` in the same version, one which appears to be slightly more polished from the build flags perspective.

- https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/kt/ktop/package.nix 
- https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/ku/kubectl-ktop/package.nix

cc @qjoly @ivankovnatsky

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374297
