From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci: add keep-sorted workflow; format and sort top-level/python-packages.nix
Date: Sun, 30 Mar 2025 14:00:01 +0000
Message-ID: <391087.c2764576362@nixpkgs.nixlore.dev>
In-Reply-To: <391087@nixpkgs.nixlore.dev>
References: <391087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391087#issuecomment-2764576362
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> install packages without fetching the nixpkgs tarball

We could use oras to install binaries in a content addressed way, storing them in ghcr.io (which has far less rate limiting).
