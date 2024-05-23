From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgsMusl.nginx: fix build
Date: Thu, 23 May 2024 00:04:25 +0000
Message-ID: <313836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313836
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsMusl.nginx: fix build

Fixes:

> error: #warning usage of non-standard #include <sys/cdefs.h> is deprecated [-Werror=cpp]

CC Musl: @yu-re-ka @alyssais @ulrikstrid
CC Nginx: @fpletz @raitobezarius @helsinki-systems

---
GitHub: https://github.com/NixOS/nixpkgs/pull/313836
base-commit: 06b2dd21c06a753983a26ecfee51e8662c930ec7
