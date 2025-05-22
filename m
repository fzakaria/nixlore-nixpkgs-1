From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nltk-data: make searchable, add all downloadables"
Date: Thu, 22 May 2025 18:18:42 +0000
Message-ID: <409843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409843
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#409482 as it broke alias eval which was only revealed in [some eval runs](https://github.com/NixOS/nixpkgs/actions/runs/15192282422/job/42732421246?pr=407738#step:9:498).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/409843
base-commit: 460bf975055f3e03b0a61c821213c6ebaf3d4493
