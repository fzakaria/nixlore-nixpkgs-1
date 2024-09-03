From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.4.1 -> 0.4.3
Date: Tue, 03 Sep 2024 06:04:57 +0000
Message-ID: <339151.c2325671567@nixpkgs.nixlore.dev>
In-Reply-To: <339151@nixpkgs.nixlore.dev>
References: <339151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339151#issuecomment-2325671567
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 339151` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- openllm
- openllm.dist
- python311Packages.bentoml
- python311Packages.bentoml.dist
- python312Packages.bentoml
- python312Packages.bentoml.dist

  6 packages built:

- hatch
- hatch.dist
- python311Packages.uv
- python311Packages.uv.dist
- uv (python312Packages.uv)
- uv.dist (python312Packages.uv.dist)
