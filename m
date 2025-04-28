From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Mon, 28 Apr 2025 20:32:31 +0000
Message-ID: <402086.c2836489497@nixpkgs.nixlore.dev>
In-Reply-To: <402086@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#issuecomment-2836489497
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed the darwin gradle is a bit messed up currently (is that specific to this package?):

I have no way to hack on stuff here though, I only have linux 🤷🏼

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 402086`

Logs: https://github.com/dtomvan/nixpkgs-review-gha/actions/runs/14716872574

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pkl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pkl

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- pkl

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- pkl
