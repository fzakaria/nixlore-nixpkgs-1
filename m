From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `with lib` usage affecting changelog version
Date: Sat, 31 May 2025 17:06:15 +0000
Message-ID: <412535.c2925444264@nixpkgs.nixlore.dev>
In-Reply-To: <412535@nixpkgs.nixlore.dev>
References: <412535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412535#issuecomment-2925444264
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for pkg in $(< pkgs); do nix-instantiate --eval --strict --json -A $pkg.meta; done

Agreed, I went through first 150 entries and then I realised there should be a better way to do this.
