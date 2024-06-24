From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] root: 6.32.00 -> 6.32.02
Date: Mon, 24 Jun 2024 22:33:19 +0000
Message-ID: <322283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322283
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* update ROOT to latest patch release 6.32.02
* don't explicitly set `tmva-pymva=OFF`: building this component of ROOT doesn't require anything that is not
already in the dependencies

---
GitHub: https://github.com/NixOS/nixpkgs/pull/322283
base-commit: 0ed1a23f587e80e677a560429e97f6669d805e05
