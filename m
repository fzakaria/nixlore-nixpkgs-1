From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Let the CI check for proper file permissions (specifically the execute bit)
Date: Thu, 17 Apr 2025 00:17:07 +0000
Message-ID: <399344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399344
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no reason for enabling the execute bit for several file types, including .nix and .patch files. See #399342.

I'm not sure if the CI already checks for proper file permissions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/399344
