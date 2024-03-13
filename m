From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Revert "{citra,yuzuPackages}: remove package"
Date: Wed, 13 Mar 2024 16:41:55 +0000
Message-ID: <295587.c1994935462@nixpkgs.nixlore.dev>
In-Reply-To: <295587@nixpkgs.nixlore.dev>
References: <295587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295587#issuecomment-1994935462
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Inaccessible tarballs that only work by the grace of `cache.nixos.org` is not an acceptable thing to knowingly merge into nixpkgs IMO.

I can see where you're coming from but note that this is a revert of a PR that IMHO was merged prematurely.

Would you be comfortable with it if I simply replaced the dead fetchers with `requireFile`? I'll have to test whether substitutes work on those.

Alternatively, I might just take a mirror and call it a day as then there'd be no technical issue anymore.
