From: "Orisphera" <Orisphera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add the --fallback option to nixos-install
Date: Thu, 24 Oct 2024 12:58:24 +0000
Message-ID: <352259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352259
X-GitHub-Login: Orisphera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Is your feature request related to a problem? Please describe.**
When I use `nixos-rebuild switch` and it fails, using `--fallback` usually works. However, it seems like there is no such option for `nixos-install`. As a result, installing NixOS may require a workaround I haven't tested yet (I've edited this part after submitting).

**Describe the solution you'd like**
Add `--fallback` to `nixos-install` that works the same as for `nixos-rebuild switch`.

**Describe alternatives you've considered**
Another possible solution is to change the CLI. For example, `nixos-rebuild switch` may be changed to `nix build --system --switch`, and `nixos-install` may be changed to `nix build --system --root /mnt`. This way, `--fallback` would work for both and it may be easier to add new options. Also, an option can be added to `nixos-install` and `nixos-rebuild` that passes arbitrary options to `nix build` or whatever they use to build.

**Additional context**
Add any other context or screenshots about the feature request here.

**Priorities**

Add :+1: to [issues you find important](https://github.com/NixOS/nix/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352259
