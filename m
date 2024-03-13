From: "peigongdsd" <peigongdsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "sarasa-gothic: 1.0.5 -> 1.0.6"
Date: Wed, 13 Mar 2024 13:11:15 +0000
Message-ID: <295609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295609
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#294879 @ChengCat  This doesn't compile since the url [https://github.com/be5invis/Sarasa-Gothic/releases/download/v1.0.6/Sarasa-TTC-v1.0.6.7z](url) returns 404. The robot needs to be altered. @ryantm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/295609
base-commit: f922c62cedac6c0b2af8df8eb8420c27b97713e8
