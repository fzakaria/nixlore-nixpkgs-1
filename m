From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Revert "{citra,yuzuPackages}: remove package"
Date: Thu, 14 Mar 2024 00:49:10 +0000
Message-ID: <295587.c1996198483@nixpkgs.nixlore.dev>
In-Reply-To: <295587@nixpkgs.nixlore.dev>
References: <295587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295587#issuecomment-1996198483
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not feel like discussing this "argument" about the source being MIA being a critical issue any further.

@Atemu I'm sorry you don't feel like discussing it, because IMO you haven't addressed the problem. The code doesn't build. The good graces of `cache.nixos.org` happening to have the sources does not constitute a Nix expression that builds. I don't care about patches, or maintenance, or any of that other stuff. I care that it does not build. We should not be merging fundamentally broken expressions into nixpkgs.
