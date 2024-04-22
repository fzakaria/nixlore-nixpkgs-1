From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bitcoin: do not build with bdb legacy wallet support
Date: Mon, 22 Apr 2024 16:13:48 +0000
Message-ID: <306043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306043
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BerkeleyDB support is deprecated and has been for some time.

Let's not build it - it helps with strange issues like https://github.com/NixOS/nixpkgs/issues/305909 for example

---
GitHub: https://github.com/NixOS/nixpkgs/pull/306043
base-commit: f98e5d632f974c6c966c0eb10a5ddbf067643498
