From: "ASHGOLDOFFICIAL" <ASHGOLDOFFICIAL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: merge `hardware.nvidia` and `hardware.nvidiaOptimus` modules
Date: Sat, 25 May 2024 15:50:51 +0000
Message-ID: <314636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314636
X-GitHub-Login: ASHGOLDOFFICIAL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Improvement suggestion
Merge `hardware.nvidia` and `hardware.nvidiaOptimus` modules because both configure Nvidia GPUs, so why not put them in one place? Preferably better integrate them with each other by adding assertion checks because I don't think that these modules are compatible with each other: non of them checks if the other is enabled, so some problems _may_ appear.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/314636
