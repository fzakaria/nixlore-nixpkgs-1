From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bitcoin: reenable bdb legacy wallet support on non-Darwin platforms
Date: Fri, 03 May 2024 11:15:49 +0000
Message-ID: <308774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308774
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Copy of commit msg

Joinmarket requires legacy wallet support:
https://github.com/JoinMarket-Org/joinmarket-clientserver/blob/79e5c3d0a79fb4456fbd8929fa5de9c5b8361a34/docs/USAGE.md#:~:text=legacy%20wallets

Also, this removes breakage for other legacy wallet users on non-Darwin platforms.

#### Things done

- [x] Built on x86_64-linux

cc @prusnak

---
GitHub: https://github.com/NixOS/nixpkgs/pull/308774
base-commit: 30f208309cace50609c6e86c4efb39f6dfc4bcb1
