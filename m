From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Texlive package descriptions not properly escaped
Date: Sat, 14 Dec 2024 13:08:39 +0000
Message-ID: <365173.c2543103514@nixpkgs.nixlore.dev>
In-Reply-To: <365173@nixpkgs.nixlore.dev>
References: <365173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365173#issuecomment-2543103514
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> b) should yield a performance gain as JSON is faster to parse than Nix

We should consider that, although I don't think the gains will be substantial. The dependency resolution in `.withPackages` is the big problem with texlive.
