From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetube: 0.23.1 -> 0.23.2
Date: Sun, 23 Feb 2025 22:08:28 +0000
Message-ID: <384596.c2677141349@nixpkgs.nixlore.dev>
In-Reply-To: <384596@nixpkgs.nixlore.dev>
References: <384596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384596#issuecomment-2677141349
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 384596`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- freetube

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- freetube

Does not build on Darwin - the name of output app is "Electron.app" for some reason, and the derivation is looking for "FreeTube.app"
