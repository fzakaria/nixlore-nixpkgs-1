From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Release branch CI test
Date: Wed, 22 Nov 2023 01:25:46 +0000
Message-ID: <269095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269095
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

CI for `pkgs/by-name` was failing on the release branch since there's no corresponding channel yet, a fix was just merged and backported though: https://github.com/NixOS/nixpkgs/pull/269094

This PR just makes sure that it works.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/269095
base-commit: 869398d84f68d4dca6b856a57ab5273b50d999ab
