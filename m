From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] misskey: clean up & 2024.11.0 -> 2025.6.3
Date: Wed, 09 Jul 2025 15:37:12 +0000
Message-ID: <423156.c3053116340@nixpkgs.nixlore.dev>
In-Reply-To: <423156@nixpkgs.nixlore.dev>
References: <423156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423156#issuecomment-3053116340
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, it builds fine for me now, even with the sandbox enabled:

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423156`

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/16172628384

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- misskey

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- misskey

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- misskey

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- misskey
