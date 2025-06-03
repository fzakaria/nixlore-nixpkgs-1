From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-slice: init at 1.4.2
Date: Tue, 03 Jun 2025 14:24:05 +0000
Message-ID: <399375.r2892684023@nixpkgs.nixlore.dev>
In-Reply-To: <399375@nixpkgs.nixlore.dev>
References: <399375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399375#pullrequestreview-2892684023
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`versionCheckHook` won't work without adding `ldflags`.
```console
> ./results/kubectl-slice-x86_64-linux/bin/kubectl-slice --version
kubectl-slice version development
```
This PR looks good, except for the `repo = pname` issue mentioned in https://github.com/NixOS/nixpkgs/pull/399375/files#r2060139949

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 399375`
Commit: `aad059a6f6b96727c412db49aecc8c6298d0e781`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubectl-slice

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubectl-slice

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- kubectl-slice

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- kubectl-slice

Reviewed-by: kachick <kachick@users.noreply.github.com>
