From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxima: don't create dangling symlink
Date: Sat, 08 Feb 2025 19:14:49 +0000
Message-ID: <380404.c2645908587@nixpkgs.nixlore.dev>
In-Reply-To: <380404@nixpkgs.nixlore.dev>
References: <380404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380404#issuecomment-2645908587
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 380404`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- cantor (libsForQt5.cantor ,plasma5Packages.cantor)
- labplot
- sage
- sageWithDoc

  :white_check_mark: 3 packages built:

- maxima
- maxima-ecl
- wxmaxima

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- cantor (libsForQt5.cantor ,plasma5Packages.cantor)
- labplot
- sage
- sageWithDoc

  :white_check_mark: 3 packages built:

- maxima
- maxima-ecl
- wxmaxima

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- maxima
- maxima-ecl

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- sage
- sageWithDoc

  :white_check_mark: 2 packages built:

- maxima
- maxima-ecl
