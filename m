From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clightning: remove failing plugin `clnrest`
Date: Mon, 04 Mar 2024 22:05:42 +0000
Message-ID: <293334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293334
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This plugin always got started with clightning but immediately failed due to the missing Python environment.

I'm currently packaging `clnrest` for nix-bitcoin.

cc @prusnak @jonasnick

## Things done

- [x] Built and tested on x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/293334
base-commit: 32062737fd2aa308f77131c86d15a3458d1211a7
