From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Gancio service fixes
Date: Mon, 09 Sep 2024 13:29:26 +0000
Message-ID: <340782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340782
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. fix ssl by default (`mkDefault` was not enough to override default values)
2. use socket between nginx and gancio
3. add back default value for baseurl (I missed that it was removed when moved into settings)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/340782
base-commit: 7438ebd9431243aa0b01502fae89c022e4facb0c
