From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] k3s: use team for maintainers
Date: Fri, 12 Jul 2024 12:17:16 +0000
Message-ID: <326542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326542
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k3s: use team for maintainers

- eliminates duplication of places to log maintainers.
- adds missing entries of upkeep.

For awareness, all K3s maintainers have maintainer privileges at [teams](https://github.com/orgs/NixOS/teams/k3s). Which enables to manipulate the maintainers list as needed to sync [team-list.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/team-list.nix).

CC @marcusramberg @yajo @Mic92 @euank @wrmilling

---
GitHub: https://github.com/NixOS/nixpkgs/pull/326542
base-commit: 8ba87fc136e5ae3c77ba810a745cebb21b6c1ccd
