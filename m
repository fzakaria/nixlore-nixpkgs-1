From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] treewide: nlohmann-json: global name migration
Date: Wed, 16 Oct 2024 19:45:52 +0000
Message-ID: <349122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349122
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- nlohmann-json:
  - migrate to pkgs/by-name
  - prefer "-" over "_" as name separator
  - add alias to deprecated name (nlohmann_json)
  - **global name migration**
  - .git-blame-ignore-revs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/349122
base-commit: 38a87f836756767f83326d41eb4bfee17a45b8ff
