From: "cameronyule" <cameronyule@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: llm-mlx
Date: Wed, 21 May 2025 16:55:40 +0000
Message-ID: <390995.c2898627875@nixpkgs.nixlore.dev>
In-Reply-To: <390995@nixpkgs.nixlore.dev>
References: <390995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390995#issuecomment-2898627875
X-GitHub-Login: cameronyule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is likely to be blocked by https://github.com/NixOS/nixpkgs/issues/349991#issuecomment-2633037542. `mlx` is currently broken in Nixpkgs, and `llm-mlx` depends on `mlx` transitively through `mlx-lm` (the names of those three packages aren't confusing at all…).
