From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlivePackages: add homepage
Date: Sat, 25 May 2024 15:40:42 +0000
Message-ID: <314355.c2131312036@nixpkgs.nixlore.dev>
In-Reply-To: <314355@nixpkgs.nixlore.dev>
References: <314355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314355#issuecomment-2131312036
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All Texlive packages are on https://ctan.org. Each package has their own url.

I mean to say, TeX Live packages do not match CTAN packages 1-1, for instance there is no 'latex-bin'.

I'd be happy to add the relevant info to `tlpdb.nix`, though. In fact, there is lots of metadata we do not currently include – it didn't really matter until we surfaced `texlivePackages`.
