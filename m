From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.flarum.createDatabaseLocally nukes an existing database
Date: Sat, 31 Aug 2024 08:57:26 +0000
Message-ID: <338577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338577
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to https://github.com/flarum/framework/issues/4018, ``services.flarum.createDatabaseLocally`` should be set to ``false`` by default and a warning added to the documentation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338577
