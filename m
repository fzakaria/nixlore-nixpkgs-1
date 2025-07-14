From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisparr: 2.0.0.1112 -> 2.0.0.1171
Date: Mon, 14 Jul 2025 01:11:03 +0000
Message-ID: <424859.c3067476454@nixpkgs.nixlore.dev>
In-Reply-To: <424859@nixpkgs.nixlore.dev>
References: <424859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424859#issuecomment-3067476454
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd: on the first run for aarch64-darwin only, it seemed to try to build the aarch64-linux package instead of aarch64-darwin.

## `nixpkgs-review` result for [#424859](https://github.com/NixOS/nixpkgs/pull/424859)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424859  -p whisparr -p nixosTests.whisparr`

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16255540580

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 test built:

- nixosTests.whisparr

  :white_check_mark: 1 package built:

- whisparr
