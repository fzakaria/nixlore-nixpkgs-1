From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-tauri: 2.12.6 -> 2.13.0
Date: Fri, 11 Dec 2026 14:17:48 +0000
Message-ID: <596864.c7623320023@nixpkgs.nixlore.dev>
In-Reply-To: <596864@nixpkgs.nixlore.dev>
References: <596864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596864#issuecomment-7623320023
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`9836441`](https://github.com/Defelo/nixpkgs-review-gha/commit/98364414f134a272db65a6347e646c8afd1573ee))

Command: `nixpkgs-review pr 596864 -p cargo-tauri -p cargo-tauri.gst-plugin -p readest -p modrinth-app -p kanri -p yaak --tests`
Commit: [`8dda956ec7e526e099bcf85dfe9f7c92ae72de0c`](https://github.com/NixOS/nixpkgs/commit/8dda956ec7e526e099bcf85dfe9f7c92ae72de0c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8dda956ec7e526e099bcf85dfe9f7c92ae72de0c..pull/596864/head))
Merge: [`5fd4cd4b17dfd7ffb0ce58c2c2a690588eeb3936`](https://github.com/NixOS/nixpkgs/commit/5fd4cd4b17dfd7ffb0ce58c2c2a690588eeb3936)

Triggered by @kleinbem (1173376)
Logs: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/48786275274/attempts/1

---
### `x86_64-linux`
:white_check_mark: 2 tests built:

- cargo-tauri.tests.version
- cargo-tauri.tests.hook
:white_check_mark: 6 packages built:

- cargo-tauri
- cargo-tauri.gst-plugin
- kanri
- yaak
- readest
- modrinth-app

---
### `aarch64-linux`
:white_check_mark: 2 tests built:

- cargo-tauri.tests.version
- cargo-tauri.tests.hook
:white_check_mark: 6 packages built:

- cargo-tauri
- cargo-tauri.gst-plugin
- kanri
- yaak
- readest
- modrinth-app

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 tests built:

- cargo-tauri.tests.hook
- cargo-tauri.tests.version
:white_check_mark: 4 packages built:

- cargo-tauri
- kanri
- modrinth-app
- yaak
