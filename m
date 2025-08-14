From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvme-cli: 2.11 -> 2.15
Date: Thu, 14 Aug 2025 16:15:50 +0000
Message-ID: <391309.c3189038737@nixpkgs.nixlore.dev>
In-Reply-To: <391309@nixpkgs.nixlore.dev>
References: <391309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391309#issuecomment-3189038737
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, when asking for a merge, you could have provided nixpkgs-review output already, for example via nixpkgs-review-gha. This would certainly speed things up, because right now you are asking for review *and* merge.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 391309`
Commit: `16b95ac98b9dca2ea75e73463c636346c6591801`

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- blivet-gui
- blivet-gui.dist
- gnomeExtensions.freon
- google-guest-agent
- google-guest-configs
- nvme-cli
- python312Packages.blivet
- python312Packages.blivet.dist
- python313Packages.blivet
- python313Packages.blivet.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- gnomeExtensions.freon
- google-guest-agent
- google-guest-configs
- nvme-cli
