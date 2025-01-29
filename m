From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.db-dtypes: 1.3.1 -> 1.4.2
Date: Wed, 29 Jan 2025 15:54:40 +0000
Message-ID: <376476.c2622035996@nixpkgs.nixlore.dev>
In-Reply-To: <376476@nixpkgs.nixlore.dev>
References: <376476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376476#issuecomment-2622035996
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 376476`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- harlequin <https://gist.github.com/natsukium/f2245c811143fcdbc90cd4db79c62251>

  :white_check_mark: 7 packages built:

- python312Packages.db-dtypes
- python312Packages.dbt-bigquery
- python312Packages.google-cloud-bigquery
- python312Packages.harlequin-bigquery
- python313Packages.db-dtypes
- python313Packages.google-cloud-bigquery
- python313Packages.harlequin-bigquery

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- harlequin
- python312Packages.dbt-bigquery <https://gist.github.com/natsukium/ffb1a75f76a92c5a0eb6322fa10a263f>
- python313Packages.google-cloud-bigquery <https://gist.github.com/natsukium/356950bb7937139e7f4dfd7f7ed60a6c>
- python313Packages.harlequin-bigquery

  :white_check_mark: 4 packages built:

- python312Packages.db-dtypes
- python312Packages.google-cloud-bigquery
- python312Packages.harlequin-bigquery
- python313Packages.db-dtypes

---
### `x86_64-darwin`

  :x: 7 packages failed to build:

- harlequin
- python312Packages.db-dtypes <https://gist.github.com/natsukium/0204b3fff8ddfd86ee514e60abd9dd3e>
- python312Packages.dbt-bigquery
- python312Packages.google-cloud-bigquery
- python312Packages.harlequin-bigquery
- python313Packages.google-cloud-bigquery <https://gist.github.com/natsukium/c1c989b2b72ef8755ca245095f0eb31b>
- python313Packages.harlequin-bigquery

  :white_check_mark: 1 package built:

- python313Packages.db-dtypes

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- harlequin
- python312Packages.dbt-bigquery <https://gist.github.com/natsukium/6e660cb86f58a912b20a32ca39b00956>
- python312Packages.harlequin-bigquery <https://gist.github.com/natsukium/a125b608e8014b8a8b62bf63df2b9f76>
- python313Packages.google-cloud-bigquery <https://gist.github.com/natsukium/aa1ee4f5a661ddb6371dd9c0cf20d46d>
- python313Packages.harlequin-bigquery

  :white_check_mark: 3 packages built:

- python312Packages.db-dtypes
- python312Packages.google-cloud-bigquery
- python313Packages.db-dtypes
