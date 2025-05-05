From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcc: 0.0.7-unstable-2025-01-13 -> 0.0.7-unstable-2025-04-30
Date: Mon, 05 May 2025 22:52:13 +0000
Message-ID: <403181.c2852558047@nixpkgs.nixlore.dev>
In-Reply-To: <403181@nixpkgs.nixlore.dev>
References: <403181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403181#issuecomment-2852558047
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 403181`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- wcc

---
### `aarch64-linux`

  :x: 1 package failed to build:

- wcc
```
error: build of '/nix/store/4gkmn614mrhxjh3afyg53vyg3dzlh33x-source.drv':
        likely URL: https://github.com/endrazine/wcc.git
         specified: sha256-JH03V1cW967yGhapk8A6iWttHHB8TKUN9hPAMP+n5bY=
            got:    sha256-f19EqkXJ97k0gjVBEBLzfNqYZ/J7sCCGBEeFsSax3uU=
```
