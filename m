From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] matrix-synapse-unwrapped: 1.129.0 -> 1.130.0
Date: Sat, 24 May 2025 11:49:09 +0000
Message-ID: <409758.c2906791171@nixpkgs.nixlore.dev>
In-Reply-To: <409758@nixpkgs.nixlore.dev>
References: <409758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409758#issuecomment-2906791171
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 409758`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 11 packages built:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 11 packages built:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist

  :x: 2 packages failed to build:

- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist

  :white_check_mark: 6 packages built:

- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist

  :x: 2 packages failed to build:

- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist

  :white_check_mark: 6 packages built:

- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist

---

failures on darwin are likely sandbox related (network errors)
