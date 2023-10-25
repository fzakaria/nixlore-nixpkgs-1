From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] displaylink: Add aarch64 support
Date: Wed, 25 Oct 2023 19:19:41 +0000
Message-ID: <263402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263402
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aarch64 support for displaylink and used kernel driver. Verified to work on aarch64 laptop.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/263402
base-commit: 8c2f678ff6041cd98f38fdfa6bcfa371b786bb88
