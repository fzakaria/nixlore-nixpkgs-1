From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: librewolf
Date: Fri, 23 Aug 2024 00:35:56 +0000
Message-ID: <336490.c2305968185@nixpkgs.nixlore.dev>
In-Reply-To: <336490@nixpkgs.nixlore.dev>
References: <336490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336490#issuecomment-2305968185
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amalgame21 Yes, just add my PR branch as an input to replace nixpkgs or copy the patch I made and override as such.
Or run: `nix run github:ryand56/nixpkgs/librewolf/ignore-upstream-nvidia-patches#librewolf` Also, use my cache: `librewolf-testing.cachix.org`
