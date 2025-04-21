From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] nodejs*: fix test failure on darwin on latest MacOS 15.4
Date: Mon, 21 Apr 2025 07:36:53 +0000
Message-ID: <400401.c2817849649@nixpkgs.nixlore.dev>
In-Reply-To: <400401@nixpkgs.nixlore.dev>
References: <400401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400401#issuecomment-2817849649
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 400401`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/14566873668

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- nodejs
- nodejs.libv8 (nodejs.libv8.libv8)
- nodejs_18
- nodejs_18.libv8 (nodejs_18.libv8.libv8)
- nodejs_22
- nodejs_22.libv8 (nodejs_22.libv8.libv8)

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- nodejs
- nodejs.libv8 (nodejs.libv8.libv8)
- nodejs_18
- nodejs_18.libv8 (nodejs_18.libv8.libv8)
- nodejs_22
- nodejs_22.libv8 (nodejs_22.libv8.libv8)

---
### `x86_64-darwin`

  :x: 6 packages failed to build:

- nodejs
- nodejs.libv8 (nodejs.libv8.libv8)
- nodejs_18
- nodejs_18.libv8 (nodejs_18.libv8.libv8)
- nodejs_22
- nodejs_22.libv8 (nodejs_22.libv8.libv8)

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- nodejs
- nodejs.libv8 (nodejs.libv8.libv8)
- nodejs_22
- nodejs_22.libv8 (nodejs_22.libv8.libv8)

  :white_check_mark: 2 packages built:

- nodejs_18
- nodejs_18.libv8 (nodejs_18.libv8.libv8)
