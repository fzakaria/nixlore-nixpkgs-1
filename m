From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Electron updates
Date: Thu, 18 Jan 2024 12:20:08 +0000
Message-ID: <281546.c1898376637@nixpkgs.nixlore.dev>
In-Reply-To: <281546@nixpkgs.nixlore.dev>
References: <281546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281546#issuecomment-1898376637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a bit unrelated but since https://github.com/yu-re-ka/nixpkgs/commit/02266dc69eb5aa8f33df6b5ccbde1c128f64001c we rely on go for git-lfs through nix-prefetch-git. Do we want to avoid to not trigger a rebuild when go is being updated?
