From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] treewide: Remove indefinite article from meta.description
Date: Fri, 07 Jun 2024 08:17:32 +0000
Message-ID: <317959.patch.755b915a158c@nixpkgs.nixlore.dev>
In-Reply-To: <317959@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959/commits/755b915a158c9d588f08e9b08da9f7f3422070cc
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix run nixpkgs#silver-searcher -- -G '\.nix$' -0l 'description.*"[Aa]n?' pkgs \
  | xargs -0 nix run nixpkgs#gnused -- -i '' -Ee 's/(description.*")[Aa]n? (.)/\1\U\2/'
---
[nixlore: this commit changes 6503 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/755b915a158c9d588f08e9b08da9f7f3422070cc.patch
