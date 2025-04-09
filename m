From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openjdk24: init at 24+36
Date: Wed, 09 Apr 2025 16:56:42 +0000
Message-ID: <397129.c2790389237@nixpkgs.nixlore.dev>
In-Reply-To: <397129@nixpkgs.nixlore.dev>
References: <397129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397129#issuecomment-2790389237
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit late, but this looks promising:

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 397129`

Logs: https://github.com/dtomvan/nixpkgs-review-gha/actions/runs/14361427530

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- jdk24 (openjdk24)
- jdk24.debug (openjdk24.debug)
- jdk24_headless (openjdk24_headless)
- jdk24_headless.debug (openjdk24_headless.debug)
- temurin-bin-24
- temurin-jre-bin-24
- zulu24

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- jdk24 (openjdk24)
- jdk24.debug (openjdk24.debug)
- jdk24_headless (openjdk24_headless)
- jdk24_headless.debug (openjdk24_headless.debug)
- temurin-bin-24
- temurin-jre-bin-24
- zulu24

---
### `x86_64-darwin`

  :white_check_mark: 3 packages built:

- jdk24 (jdk24_headless, openjdk24, openjdk24_headless, zulu24)
- temurin-bin-24
- temurin-jre-bin-24

---
### `aarch64-darwin`

  :white_check_mark: 3 packages built:

- jdk24 (jdk24_headless, openjdk24, openjdk24_headless, zulu24)
- temurin-bin-24
- temurin-jre-bin-24
