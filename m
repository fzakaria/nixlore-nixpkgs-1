From: "shift" <shift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] go-dnscollector: init package
Date: Fri, 25 Oct 2024 15:02:29 +0000
Message-ID: <351194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351194
X-GitHub-Login: shift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inited the go-dnscollector package. and added myself to the maintainers.

## Things done
 Built and tested on multiple x86_64 machines.

- Built on platform(s)
  - [*] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [*] Tested, as applicable:
- [*] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/351194
base-commit: da8175085c31a660211534f1cb111f78503216e3
