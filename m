From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dkimproxy: fix running
Date: Sat, 30 Dec 2023 14:28:43 +0000
Message-ID: <277729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277729
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on my production NixOS 23.11. Without this, starting the dkimproxy-out module fails with a "failed to compile" issue referencing Crypto::PK::Ed25519.

Currently being the only maintainer, I'll self-merge this as soon as tests pass, as well as backport :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/277729
base-commit: 64af988b08e9c5b219205ad3c2833af4eef6c194
