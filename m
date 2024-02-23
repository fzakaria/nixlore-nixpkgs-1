From: "gekoke" <gekoke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wleave: add missing resources
Date: Fri, 23 Feb 2024 09:53:13 +0000
Message-ID: <290835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290835
X-GitHub-Login: gekoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds resources (icons and default config files) to the derivation, and patches
the program to point to them. Without these, the program lacks a default configuration and `nix run nixpkgs#wleave` doesn't work.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/290835
base-commit: f305ff3011bbbac55d894a865343a656fe77ee62
