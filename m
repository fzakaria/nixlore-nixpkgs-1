From: "csullivannet" <csullivannet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert compromised xz version
Date: Sun, 31 Mar 2024 16:52:19 +0000
Message-ID: <300509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300509
X-GitHub-Login: csullivannet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Revert to `5.4.6`, last version before known compromised `5.6.0` and `5.6.1` releases.

See also: https://openwall.com/lists/oss-security/2024/03/29/4

## Things done

This PR has not been tested, but reverted to known good version/hash prior to upgrade to `5.6.0`: https://github.com/NixOS/nixpkgs/commit/5c7c19cc7ef416b2f4a154263c6d04a50bbac86c

---
GitHub: https://github.com/NixOS/nixpkgs/pull/300509
base-commit: 35a3c22cf05dbdfedad8b4f5ce263f1f2e0694e1
