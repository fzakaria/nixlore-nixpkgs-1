From: "reinismu" <reinismu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prefetch-npm-deps: add support for npm alias schema in version spec
Date: Thu, 16 Nov 2023 15:55:29 +0000
Message-ID: <267912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267912
X-GitHub-Login: reinismu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before it would try to do Http request against "npm:string-width@4.2.3" which would fail after 15 minutes. While at it I improved errors.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267912
base-commit: 1ecfdb40cc69c147a5ada2da5ac70eab3a26a114
