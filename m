From: "croissong" <croissong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] updatecli: init at 0.70.0
Date: Mon, 08 Jan 2024 17:17:43 +0000
Message-ID: <279640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279640
X-GitHub-Login: croissong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

[Updatecli](https://updatecli.io/) is a command-line tool for declarative dependency management.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/279640
base-commit: 9d32b3ac31ed636faed42947453fd73ef356eed3
