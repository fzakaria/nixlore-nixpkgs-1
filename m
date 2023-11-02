From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fix nixosTests.pleroma
Date: Thu, 02 Nov 2023 06:45:36 +0000
Message-ID: <264951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264951
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This NixOS test started to fail with a TLS-related error after the last toot update. Seems like a regression in toot itself, or maybe something wrong in the test.

We should fix that before the next ZHF.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264951
