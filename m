From: "carstoid" <carstoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] add writable option to services.ttyd
Date: Sun, 19 Nov 2023 14:09:15 +0000
Message-ID: <268504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268504
X-GitHub-Login: carstoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

addresses breaking change in ttyd 1.7.4, where the web terminal is now readonly by default, by providing a new option "writable"

see issue https://github.com/NixOS/nixpkgs/issues/268501

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268504
base-commit: d24767aa8b609be59306861f16a4e8bc24723099
