From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sops: 3.9.2 -> 3.9.3
Date: Wed, 01 Jan 2025 14:41:38 +0000
Message-ID: <369793.c2567034874@nixpkgs.nixlore.dev>
In-Reply-To: <369793@nixpkgs.nixlore.dev>
References: <369793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369793#issuecomment-2567034874
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. Why are there so many rebuilds? It should only affect `sops` and `kubernetes-helmPlugins.helm-secrets`.

My run:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369793`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- kubernetes-helmPlugins.helm-secrets
- sops

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- kubernetes-helmPlugins.helm-secrets
- sops

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- kubernetes-helmPlugins.helm-secrets
- sops
