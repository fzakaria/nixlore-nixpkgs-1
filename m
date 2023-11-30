From: "jmastr" <jmastr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ycmd: unstable-2022-08-15 -> unstable-2023-11-06
Date: Thu, 30 Nov 2023 11:49:49 +0000
Message-ID: <271169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271169
X-GitHub-Login: jmastr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ycmd is currently not working in master/release-23.11, because of switch to python 3.11.

It has a direct dependency to vimPlugins.YouCompleteMe, which also stopped working because of it after switching to 23.11.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/271169
base-commit: 4052ea54b7761120c99fd144b0671f5615283dcf
