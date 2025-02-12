From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkAzExtension: add import check (and test?)
Date: Wed, 12 Feb 2025 08:09:14 +0000
Message-ID: <381389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381389
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, we won't catch missing dependencies on update looking at the build result of the CI, see https://github.com/NixOS/nixpkgs/pull/381361. We should add an import check to ensure the built extension is functional.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/381389
