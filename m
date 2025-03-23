From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] cassandra: 4.1.7 -> 4.1.8, cassandra_3_11: 3.11.12 -> 3.11.18, cassandra_3_0: 3.0.28 -> 3.0.31
Date: Sun, 23 Mar 2025 13:03:33 +0000
Message-ID: <391917.r2708574924@nixpkgs.nixlore.dev>
In-Reply-To: <391917@nixpkgs.nixlore.dev>
References: <391917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391917#pullrequestreview-2708574924
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`cassandra.tests` is passing, `cassandra_3_11.tests` and `cassandra_3_0.tests` failures are not new.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 391917`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- cassandra (cassandra_4)
- cassandra_3_0
- cassandra_3_11

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
