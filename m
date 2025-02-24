From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: re-enable lld on Darwin
Date: Mon, 24 Feb 2025 20:41:04 +0000
Message-ID: <384832.c2679597528@nixpkgs.nixlore.dev>
In-Reply-To: <384832@nixpkgs.nixlore.dev>
References: <384832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384832#issuecomment-2679597528
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 384832`

Logs: https://github.com/MisileLab/nixpkgs-review-gha/actions/runs/13505647411

---
### `x86_64-linux`

  :x: 1 package failed to build:

- windmill

  :white_check_mark: 9 packages built:

- deno
- era
- quarto
- quartoMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- silverbullet

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper

  :x: 1 package failed to build:

- windmill

  :white_check_mark: 5 packages built:

- deno
- era
- quarto
- quartoMinimal
- silverbullet

---
### `x86_64-darwin`

  :white_check_mark: 5 packages built:

- deno
- era
- quarto
- quartoMinimal
- silverbullet

---
### `aarch64-darwin`

  :white_check_mark: 5 packages built:

- deno
- era
- quarto
- quartoMinimal
- silverbullet
