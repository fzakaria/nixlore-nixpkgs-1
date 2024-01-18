From: "devvythelopper" <devvythelopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: combine imparative and declarative containers
Date: Thu, 18 Jan 2024 08:21:46 +0000
Message-ID: <281722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281722
X-GitHub-Login: devvythelopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a feature request as I did not see a template for feature requests. I like nixos-containers, and I would like to have a mixed approach:

- declare the container and its network parameters and capabilities in configuration.nix BUT without specifying any `config = {...};` for it
- install/update the container only via `nixos-container update --config-file ...`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281722
