From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.23.2 -> 1.23.3
Date: Mon, 17 Feb 2025 20:28:21 +0000
Message-ID: <382910.r2621904346@nixpkgs.nixlore.dev>
In-Reply-To: <382910@nixpkgs.nixlore.dev>
References: <382910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382910#pullrequestreview-2621904346
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
$ nix build -f nixpkgs/ gitea.passthru.tests --print-out-paths
/nix/store/kynnjf6l9dslikz3ibhkbrnk5h9k9ymw-vm-test-run-gitea-postgres
/nix/store/4iz3nzd61rngwri1nh671yb2y16yhg44-vm-test-run-gitea-mysql
/nix/store/8a5jklp4qbssvqb0mjhsh55wnhaxfgf0-vm-test-run-gitea-sqlite3
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 382910`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- gitea
- gitea.data

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
