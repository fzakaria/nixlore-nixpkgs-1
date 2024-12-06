From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] splice.nix: make pkgs splicedPackages when required
Date: Fri, 06 Dec 2024 17:10:03 +0000
Message-ID: <362499.c2523764161@nixpkgs.nixlore.dev>
In-Reply-To: <362499@nixpkgs.nixlore.dev>
References: <362499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362499#issuecomment-2523764161
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we add a `__splicedPackages = pkgs` alias (with warning?)

AFAIK currently `__splicedPackages == pkgs` for non-cross targets
