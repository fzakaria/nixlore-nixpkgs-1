From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python312Packages.dask: 2024.12.1 -> 2025.1.0; various fixes
Date: Tue, 11 Feb 2025 21:09:13 +0000
Message-ID: <381082.rc1951606277@nixpkgs.nixlore.dev>
In-Reply-To: <381082.patch.f038704a74d5@nixpkgs.nixlore.dev>
References: <381082@nixpkgs.nixlore.dev> <381082.patch.f038704a74d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381082#discussion_r1951606277
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-expr/default.nix b/pkgs/development/python-modules/dask-expr/default.nix

This commit should be put at the end of the series, so the intermediate commits still eval.
