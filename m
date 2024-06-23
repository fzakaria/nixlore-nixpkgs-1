From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pydantic-core: fix cargoDeps hash
Date: Sun, 23 Jun 2024 13:18:51 +0000
Message-ID: <321960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321960
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.pydantic-core: fix hash

![image](https://github.com/NixOS/nixpkgs/assets/5861043/e4c1f005-bd20-49dd-991e-be4ea632d9ff)

Found this problem at [libimobiledevice build](https://github.com/NixOS/nixpkgs/pull/321723#issuecomment-2184693488).

I don't know yet why hash changed. But this fixes builds for other packages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/321960
base-commit: 217c4b94ef57edc9ebc6d3e1c5e75365c52245ca
