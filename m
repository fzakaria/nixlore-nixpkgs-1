From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Sun, 27 Apr 2025 13:07:28 +0000
Message-ID: <402086.c2833451213@nixpkgs.nixlore.dev>
In-Reply-To: <402086@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#issuecomment-2833451213
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like somethings messed up with the foojay entry in the lockfile:

Relevant logs: [here](https://github.com/dtomvan/nixpkgs-review-gha/actions/runs/14692110820/job/41228853090#step:7:1946) and [here](https://github.com/dtomvan/nixpkgs-review-gha/actions/runs/14692110820/job/41228853090#step:7:3258)

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 402086`

Logs: https://github.com/dtomvan/nixpkgs-review-gha/actions/runs/14692110820

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pkl

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pkl

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- pkl

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- pkl
