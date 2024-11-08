From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] [python-updates] Recurse into python313Packages
Date: Fri, 08 Nov 2024 22:48:12 +0000
Message-ID: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Early prep for the 25.05 release cycle.

- Recurse into python313Packages
- Stop recursing into python311Packages
- Update the default numpy version

---
GitHub: https://github.com/NixOS/nixpkgs/pull/354627
base-commit: 2b09ab2b076b10add0e203d215220fc47dc85e1d
