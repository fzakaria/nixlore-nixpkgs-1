From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchCargoVendor should apply patches before changing to cargoRoot
Date: Thu, 30 Jan 2025 13:34:02 +0000
Message-ID: <377975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377975
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, a patch that works in the package derivation won't work in the fetchCargoVendor derivation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377975
