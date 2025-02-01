From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Sat, 01 Feb 2025 17:50:16 +0000
Message-ID: <376129.r2588376484@nixpkgs.nixlore.dev>
In-Reply-To: <376129@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#pullrequestreview-2588376484
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 376129`

Logs: https://github.com/Tert0/nixpkgs-review-gha/actions/runs/13089577530

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.torcheval
- python312Packages.torcheval.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python312Packages.torcheval
- python312Packages.torcheval.dist

---
I think this is the relevant log line:
```
FileNotFoundError: [Errno 2] No such file or directory: '/build/torchtnt-nightly-2023.1.25/requirements.txt'
```
