From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gurk-rs: 0.4.0 -> 0.4.2
Date: Fri, 05 Jan 2024 17:15:00 +0000
Message-ID: <278963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278963
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SignalCorp's servers will no longer allow new registrations using the libraries locked down by version 0.4.0, so this upgrade is required for all newly-enrolled devices.

The error message produced by v0.4.0 is quite cryptic and hidden by default.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/278963
base-commit: aaf69db7740417c8267844c023539f6b7952bb66
