From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR #321550 causes bugs with nix and markdown grammars
Date: Fri, 23 Aug 2024 14:47:35 +0000
Message-ID: <332580.c2307247835@nixpkgs.nixlore.dev>
In-Reply-To: <332580@nixpkgs.nixlore.dev>
References: <332580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332580#issuecomment-2307247835
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

right, so, we need to stop nvim-treesitter from vendoring them in so that we can copy them without creating duplicates, so that we do it properly
