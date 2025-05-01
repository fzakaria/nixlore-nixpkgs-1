From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [Backport release-24.11] thunderbird-bin: add 137.0.2 as thunderbird-latest-bin
Date: Thu, 01 May 2025 04:21:13 +0000
Message-ID: <403212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403212
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #390091 but `thunderbird-bin = thunderbird-esr-bin` instead of `thunderbird-latest-bin`.

This will prevent conflicts with backports of future updates.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/403212
base-commit: a8b61905f62148cded3513de89f4aea40ccb3e4b
