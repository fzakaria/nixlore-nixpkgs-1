From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: Build as a standalone without Python
Date: Sat, 23 Nov 2024 07:11:12 +0000
Message-ID: <357113.c2495377262@nixpkgs.nixlore.dev>
In-Reply-To: <357113@nixpkgs.nixlore.dev>
References: <357113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357113#issuecomment-2495377262
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the case of uv(though not ruff),`cargo install --git https://github.com/astral-sh/uv uv` mentioned as a way to install `uv`, which doesn't touch the maturin build system at all: https://docs.astral.sh/uv/getting-started/installation, so I wouldn't quite consider that sidestepping the original build system at least in that case.
