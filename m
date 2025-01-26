From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.lze: 0.4.5 -> 0.5.0
Date: Sun, 26 Jan 2025 09:49:46 +0000
Message-ID: <376929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376929
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed slight mutability bug in beforeAll hook with startup plugins

Allowed handlers to accept false as a value and work properly

slight performance refactor

added lze.x by default rather than requiring setup step for them

This is a pure nvim lua plugin with no filesystem checks or outside dependencies

---
GitHub: https://github.com/NixOS/nixpkgs/pull/376929
base-commit: 1fbdba426389ececc9093c69ad62d4901d524745
