From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonschema-cli: 0.29.0 -> 0.29.1
Date: Fri, 28 Mar 2025 09:17:59 +0000
Message-ID: <393936.r2724783918@nixpkgs.nixlore.dev>
In-Reply-To: <393936@nixpkgs.nixlore.dev>
References: <393936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393936#pullrequestreview-2724783918
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

https://github.com/Stranger6667/jsonschema/compare/rust-v0.29.0...rust-v0.29.1
```console
> ./bin/jsonschema-cli <(echo '{"maxLength": 5}') --instance <(echo '"exact"')
/proc/self/fd/12 - VALID

> ./bin/jsonschema-cli <(echo '{"maxLength": 5}') --instance <(echo '"longer"')
/proc/self/fd/12 - INVALID. Errors:
1. "longer" is longer than 5 characters
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 393936`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jsonschema-cli

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- jsonschema-cli

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- jsonschema-cli

Reviewed-by: kachick <kachick@users.noreply.github.com>
