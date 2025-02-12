From: "timoteuszelle" <timoteuszelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] gmic: fix maintainer name and indentation
Date: Wed, 12 Feb 2025 11:15:53 +0000
Message-ID: <381431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381431
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gmic: fix maintainer name and indentation

Fixed the maintainer line in the gmic package to correctly reference
`lib.maintainers.timoteuszelle` and ensured proper indentation.
This change resolves the maintainer attribution issue in the package definition.

I've tested the package build on x86_64-linux and confirmed it builds successfully.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/381431
base-commit: 67079b6e335a13909a8ea90d77bd86ecaf4acf89
