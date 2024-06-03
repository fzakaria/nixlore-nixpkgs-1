From: "viserctul" <viserctul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yazi: fix plugins and flavors config
Date: Mon, 03 Jun 2024 03:27:59 +0000
Message-ID: <316794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316794
X-GitHub-Login: viserctul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to install yazi with plugins, failed, discovered a typo of ```concatMapStringsSep``` instead of ```concatStringsSep``` in the package that makes build fail when plugins or flavors options are not default empty sets

---
GitHub: https://github.com/NixOS/nixpkgs/pull/316794
base-commit: 8688137b77c507c41a5070a5ecf94702e199f08e
