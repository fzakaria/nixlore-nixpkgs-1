From: "timoteuszelle" <timoteuszelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] stack-client: init at 5.3.1
Date: Wed, 12 Feb 2025 08:53:18 +0000
Message-ID: <381404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381404
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

• Built on platform(s)
  [✓] x86_64-linux
  [ ] aarch64-linux (no access to platform)
  [ ] x86_64-darwin (no access to platform)
  [ ] aarch64-darwin (no access to platform)

• For non-Linux: Is sandboxing enabled in nix.conf? (See Nix manual)
  [ ] sandbox = relaxed
  [ ] sandbox = true
  Note: Not applicable as only testing on Linux platform

[✓] Tested basic functionality of all binary files (./result/bin/)
  - Verified stack-client starts and connects successfully
  - Tested basic chat functionality
  - Verified connection to Stack Exchange network

[ ] Tested compilation of all packages that depend on this change
  Note: This is a new package, so there are no dependent packages yet

Additional Notes:
- This is a new package introducing the Stack Exchange client
- Package builds and functions correctly on x86_64-linux
- Darwin builds are currently skipped in CI as I don't have access to these platforms
- Would appreciate help from maintainers with Darwin systems for testing

---
GitHub: https://github.com/NixOS/nixpkgs/pull/381404
base-commit: 80b6c1af983a8b7d61fd422a8fe691874d81ad26
