From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hyprsunset: fix and enable strictDeps
Date: Thu, 19 Dec 2024 19:11:52 +0000
Message-ID: <366614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366614
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hyprwayland-scanner is incorrectly required as regular pkg-config dependency. The upstream build blindly executes hyprwayland-scanner anyway, so we can just remove the requirement.

ref. #178468

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/366614
base-commit: 40c216814180e1c76ddba69c17dbd529769f85db
