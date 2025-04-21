From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] nodejs*: fix test failure on darwin on latest MacOS 15.4
Date: Mon, 21 Apr 2025 08:59:47 +0000
Message-ID: <400401.c2817980989@nixpkgs.nixlore.dev>
In-Reply-To: <400401@nixpkgs.nixlore.dev>
References: <400401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400401#issuecomment-2817980989
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 400401`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/14566915207

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- nodejs-slim_18
- nodejs-slim_18.libv8 (nodejs-slim_18.libv8.libv8)
- nodejs-slim_22
- nodejs-slim_22.libv8 (nodejs-slim_22.libv8.libv8)
- nodejs-slim_23
- nodejs-slim_23.libv8 (nodejs-slim_23.libv8.libv8)

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- nodejs-slim_18
- nodejs-slim_18.libv8 (nodejs-slim_18.libv8.libv8)
- nodejs-slim_22
- nodejs-slim_22.libv8 (nodejs-slim_22.libv8.libv8)
- nodejs-slim_23
- nodejs-slim_23.libv8 (nodejs-slim_23.libv8.libv8)

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- nodejs-slim_22
- nodejs-slim_22.libv8 (nodejs-slim_22.libv8.libv8)
- nodejs-slim_23
- nodejs-slim_23.libv8 (nodejs-slim_23.libv8.libv8)

  :white_check_mark: 2 packages built:

- nodejs-slim_18
- nodejs-slim_18.libv8 (nodejs-slim_18.libv8.libv8)

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- nodejs-slim_22
- nodejs-slim_22.libv8 (nodejs-slim_22.libv8.libv8)
- nodejs-slim_23
- nodejs-slim_23.libv8 (nodejs-slim_23.libv8.libv8)

  :white_check_mark: 2 packages built:

- nodejs-slim_18
- nodejs-slim_18.libv8 (nodejs-slim_18.libv8.libv8)
