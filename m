From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.4.4 -> 0.4.6
Date: Sat, 07 Sep 2024 07:06:09 +0000
Message-ID: <340229.c2335097908@nixpkgs.nixlore.dev>
In-Reply-To: <340229@nixpkgs.nixlore.dev>
References: <340229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340229#issuecomment-2335097908
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 340229` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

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
