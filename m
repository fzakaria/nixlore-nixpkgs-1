From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [python3Packages.]uv: Remove dependencies on `cmake` and `pkg-config`
Date: Fri, 16 May 2025 18:40:16 +0000
Message-ID: <407665.c2887435408@nixpkgs.nixlore.dev>
In-Reply-To: <407665@nixpkgs.nixlore.dev>
References: <407665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407665#issuecomment-2887435408
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 407665 --skip-package-regex home-assistant.*`

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.bentoml
- python312Packages.bentoml.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist

  :white_check_mark: 9 packages built:

- hatch
- hatch.dist
- prefect
- prefect.dist
- python312Packages.uv
- python312Packages.uv.dist
- python313Packages.uv
- python313Packages.uv.dist
- uv
