From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] barrier: fix 'uint8_t' is not a member of 'std'
Date: Mon, 08 Jan 2024 21:48:41 +0000
Message-ID: <279694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279694
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a build failure on https://github.com/NixOS/nixpkgs/pull/275620

---
GitHub: https://github.com/NixOS/nixpkgs/pull/279694
base-commit: c999add543505bfad4d2c7be9583010225d2527e
