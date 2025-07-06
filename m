From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/keycloak: keycloak should run as non-root
Date: Sun, 06 Jul 2025 00:59:01 +0000
Message-ID: <422823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422823
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-apps/keycloak.nix, it does not appear a non-root user is used to run the systemd services. This increases potential attack surface. A non-root user and group with minimal permissions should be created to better sandbox keycloak.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422823
