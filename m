From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny-{unwrapped,desktop}: 4.2.2 -> 4.2.3
Date: Wed, 13 Nov 2024 14:14:18 +0000
Message-ID: <355545.c2473741555@nixpkgs.nixlore.dev>
In-Reply-To: <355545@nixpkgs.nixlore.dev>
References: <355545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355545#issuecomment-2473741555
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 355545 --extra-nixpkgs-config '{ allowInsecurePredicate = pkg: true; }'`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- cinny (cinny-unwrapped)
- cinny-desktop

---
### `aarch64-linux`

  :x: 1 package failed to build:

- cinny-desktop

  :white_check_mark: 1 package built:

- cinny (cinny-unwrapped)

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- cinny (cinny-unwrapped)
- cinny-desktop

logs: https://gist.github.com/Scrumplex/be27c52a030d081a27b8dabd4e877a3d
