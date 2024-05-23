From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rPackages.quarto patch needs to be updated due to changes upstream
Date: Thu, 23 May 2024 20:03:57 +0000
Message-ID: <314080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314080
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch https://github.com/NixOS/nixpkgs/blob/3bea02fa06b3e56f68d98ad3ecb71fe634c45027/pkgs/development/r-modules/default.nix#L1306 needs to be updated. The relevant line upstream is now https://github.com/quarto-dev/quarto-r/blob/main/R/quarto.R#L20

### Notify maintainers
@Kupac @jbedo @b-rodrigues

---
GitHub: https://github.com/NixOS/nixpkgs/issues/314080
