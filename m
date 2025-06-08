From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mpv-handler: init at 0.3.16
Date: Sun, 08 Jun 2025 05:27:53 +0000
Message-ID: <414920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414920
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Add [mpv-handler](https://github.com/kelciour/mpv-handler), a simple URL scheme handler to launch videos directly in `mpv`, e.g. using `mpv://...` or `mpv-debug://...`.

This tool is useful for integrating video playback in `mpv` from browsers or external apps via custom protocol links.

Also added myself to `lib/maintainers.nix`.

## Things done

- Built on platform(s):
  - [x] x86_64-linux
- Tested:
  - [x] Built with `nix build .#mpv-handler`
  - [x] Verified basic functionality (`mpv-handler mpv://...` works)
- [x] Added `meta.maintainers = with maintainers; [ lonerOrz ];`
- [x] Added myself to `lib/maintainers.nix`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/414920
base-commit: 99d7ed40ce08fceb6d2782d89ebaf3454184da5f
