From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: migrate to `python-modules`
Date: Wed, 23 Oct 2024 05:48:55 +0000
Message-ID: <350634.rc1811917783@nixpkgs.nixlore.dev>
In-Reply-To: <350634.patch.6a2c4e36076d@nixpkgs.nixlore.dev>
References: <350634@nixpkgs.nixlore.dev> <350634.patch.6a2c4e36076d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350634#discussion_r1811917783
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruff-lsp/package.nix b/pkgs/by-name/ru/ruff-lsp/package.nix

postPatch should be removed in this setup
