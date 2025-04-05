From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] gitlab: 17.9.3 -> 17.10.1
Date: Sat, 05 Apr 2025 22:05:21 +0000
Message-ID: <395180.c2781110899@nixpkgs.nixlore.dev>
In-Reply-To: <395180@nixpkgs.nixlore.dev>
References: <395180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395180#issuecomment-2781110899
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 395180`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- gitaly
- gitlab
- gitlab-ee
- gitlab-pages
- gitlab-shell
- gitlab-workhorse

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- gitlab
- gitlab-ee

  :white_check_mark: 4 packages built:

- gitaly
- gitlab-pages
- gitlab-shell
- gitlab-workhorse

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- gitaly
- gitlab-pages

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- gitlab-pages

---

For the two build failures my connection to the buildbox timed out - so not necessarily a problem.
