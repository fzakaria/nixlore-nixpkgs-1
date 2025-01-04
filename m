From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reSnap: init at 2.5.2
Date: Sat, 04 Jan 2025 19:37:47 +0000
Message-ID: <334700.c2571392683@nixpkgs.nixlore.dev>
In-Reply-To: <334700@nixpkgs.nixlore.dev>
References: <334700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334700#issuecomment-2571392683
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 334700`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- resnap

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- resnap

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- resnap

---

The build failure on aarch64-darwin is because I wasn't able to build imagemagick, not sure why. Unrelated to this PR.
