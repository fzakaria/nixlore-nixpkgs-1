From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix typo in name of postgrest configuration options.
Date: Mon, 26 May 2025 18:45:09 +0000
Message-ID: <411197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411197
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fixes a typo in the module definition for the postgrest service.
The config-file key is 'server-unix-socket-mode' not 'service-unix-socket-mode'.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/411197
base-commit: d605bf122339315412d0a086e8a0b5c4cbe5aa5b
