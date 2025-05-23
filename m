From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tigervnc: 1.14.0 -> 1.15.0, also use `tag` / `hash` / `finalAttrs`
Date: Fri, 23 May 2025 06:43:38 +0000
Message-ID: <409035.c2903430910@nixpkgs.nixlore.dev>
In-Reply-To: <409035@nixpkgs.nixlore.dev>
References: <409035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409035#issuecomment-2903430910
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [..] perhaps set meta.platforms to linux for now if we can't get it to work on darwin

Unfortunatelly, I can't judge or test Darwin builds.  It seems the Darwin builds got broken somewhere between [24.11 branch-off](https://hydra.nixos.org/build/295215672) and [25.05 branch-off](https://hydra.nixos.org/build/297770368).  From reading https://github.com/TigerVNC/tigervnc/issues/877 I guess Darwin should be supported in general.  So instead of changing `platform`, I added the `broken` flag to indicate that this might be fixable.
