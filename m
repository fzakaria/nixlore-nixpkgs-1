From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `flutter build` tests
Date: Sat, 21 Oct 2023 10:11:02 +0000
Message-ID: <262507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262507
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We should add tests to the `flutter` derivation that run `flutter build` for every supported platform (currently Android, Web, and Linux).

This will avoid issues like #260278 - such an obvious and disruptive regression should never have made it past review.

@NixOS/flutter

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262507
