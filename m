From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shairport-sync: enable additional features
Date: Thu, 14 Nov 2024 17:52:13 +0000
Message-ID: <353219.c2477060893@nixpkgs.nixlore.dev>
In-Reply-To: <353219@nixpkgs.nixlore.dev>
References: <353219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353219#issuecomment-2477060893
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a variant for airplay2, as airplay 1 and 2 can't be built into the same binary.

-----
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 353219`

----
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- alac
- alac.dev

----

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 353219`

---

### `x86_64-linux`

  :white_check_mark: 4 packages built:

- alac
- alac.dev
- shairport-sync
- shairport-sync-airplay2
