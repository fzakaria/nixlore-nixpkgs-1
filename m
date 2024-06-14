From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support Go templates in the YAML generator
Date: Fri, 14 Jun 2024 04:15:17 +0000
Message-ID: <319716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319716
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applications such as Authelia support embedding Go templates as YAML values: https://www.authelia.com/reference/guides/templating/

This allows you to do things like read values in YAML lists from files, which wouldn't be possible otherwise. This is useful for secrets.

nixpkgs' YAML generator currently doesn't support this type of value, which forces you to just use raw YAML, which is inconvenient if you'd like to break up your configuration into multiple files.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319716
