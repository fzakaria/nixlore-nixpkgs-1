From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: diffusers: checkPhase is extremely resource intensive
Date: Mon, 19 Feb 2024 22:52:44 +0000
Message-ID: <290055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290055
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diffusers builtin tests are slow, very cpu intensive and use a fair chunk of RAM. I've been running it for about an hour on a 32 core system and it's using all cores.

Is there an easy way to make these part of passthru.tests instead of the checkPhase so they're not built on every rebuild?

cc maintainer @natsukium

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290055
