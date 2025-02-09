From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: fix build with noBrokenSymlinks
Date: Sun, 09 Feb 2025 18:39:06 +0000
Message-ID: <380354.c2646474337@nixpkgs.nixlore.dev>
In-Reply-To: <380354@nixpkgs.nixlore.dev>
References: <380354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380354#issuecomment-2646474337
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 380354`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- n8n

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- n8n

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- n8n

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- n8n

---

IIRC, those build failures on darwin were either already on master or happening due to the sandbox. In any case the build can't be more broken than right now.
