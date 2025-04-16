From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nomadnet: 0.6.1 -> 0.6.2, rns: 0.9.3 -> 0.9.4
Date: Wed, 16 Apr 2025 08:46:25 +0000
Message-ID: <398945.r2771698462@nixpkgs.nixlore.dev>
In-Reply-To: <398945@nixpkgs.nixlore.dev>
References: <398945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398945#pullrequestreview-2771698462
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on NixOS and LGTM, thnx!

Something to note for the maintainers, starting from the next release, the RNS [license has changed](https://github.com/markqvist/Reticulum/discussions/790#discussioncomment-12847897).

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 398945`

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- python312Packages.lxmf
- python312Packages.lxmf.dist
- python312Packages.nomadnet
- python312Packages.nomadnet.dist
- rns (python312Packages.rns)
- rns.dist (python312Packages.rns.dist)
- python313Packages.lxmf
- python313Packages.lxmf.dist
- python313Packages.nomadnet
- python313Packages.nomadnet.dist
- python313Packages.rns
- python313Packages.rns.dist

Reviewed-by: Erethon <Erethon@users.noreply.github.com>
