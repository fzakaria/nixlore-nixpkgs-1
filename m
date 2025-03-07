From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fumosay: init at 1.2.2
Date: Fri, 07 Mar 2025 21:02:44 +0000
Message-ID: <388027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388027
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this commit adds the [fumosay](https://github.com/randomtwdude/fumosay) package following the install procedure described in its repository https://github.com/randomtwdude/fumosay?tab=readme-ov-file#install

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = relaxed`
  - [x] `sandbox = true`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/388027
base-commit: 7da77d50fff9b0e575d04991d9448e74dce0f364
