From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] FreeBSD stdenv: re-init
Date: Wed, 21 Aug 2024 18:49:10 +0000
Message-ID: <328582.c2302742432@nixpkgs.nixlore.dev>
In-Reply-To: <328582@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582#issuecomment-2302742432
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still need them to be built by hydra, right? Can we enable recursive-nix in hydra or do I have to rewrite that logic?
