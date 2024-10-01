From: "rawkode" <rawkode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove Dependency on lists.gnu.org
Date: Tue, 01 Oct 2024 12:09:40 +0000
Message-ID: <345694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345694
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, sharutils requires 2 patches from lists.gnu.org and it's been offline for many hours:

https://github.com/NixOS/nixpkgs/blob/9fbc876a0d291e37510f2c10976bc6c21fb85282/pkgs/tools/archivers/sharutils/default.nix#L39

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345694
