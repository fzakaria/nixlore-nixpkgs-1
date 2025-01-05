From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-server: fix broken build on GCC 14
Date: Sun, 05 Jan 2025 02:53:00 +0000
Message-ID: <370753.c2571480169@nixpkgs.nixlore.dev>
In-Reply-To: <370753@nixpkgs.nixlore.dev>
References: <370753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370753#issuecomment-2571480169
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370753`

---
### `x86_64-linux`

  :x: 11 packages failed to build:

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

  :white_check_mark: 11 packages built:

- python312Packages.djangosaml2
- python312Packages.djangosaml2.dist
- python312Packages.pysaml2
- python312Packages.pysaml2.dist
- seafile-server (python312Packages.seaserv)
- python313Packages.djangosaml2
- python313Packages.djangosaml2.dist
- python313Packages.pysaml2
- python313Packages.pysaml2.dist
- python313Packages.seaserv
- seahub
