From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Dovecot: Do not include empty sieve_extensions and sieve_global_extensions
Date: Fri, 19 Jan 2024 00:23:34 +0000
Message-ID: <281915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281915
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Setting them to empty string will disable the default behaviour, leading to missing extensions.

@2xsaiko Thanks for adding proper imapsieve support, it let me remove a bunch of custom configs!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/281915
base-commit: eb42a295eb59ed71727a4e144006d46628dc55b3
