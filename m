From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wayland: add gtk portal to all applicable compositors
Date: Mon, 30 Sep 2024 11:31:33 +0000
Message-ID: <342646.c2382932334@nixpkgs.nixlore.dev>
In-Reply-To: <342646@nixpkgs.nixlore.dev>
References: <342646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342646#issuecomment-2382932334
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If `enableWlrPortal` is true, setting `xdg.portal.extraPortals` may conflict
> 
> https://github.com/NixOS/nixpkgs/blob/1331a3c64bc9f7afb8115dcd17cd66857838e49b/nixos/modules/programs/wayland/wayland-session.nix#L20
> 
> 
> https://github.com/NixOS/nixpkgs/blob/1925c603f17fc89f4c8f6bf6f631a802ad85d784/nixos/modules/config/xdg/portals/wlr.nix#L53-L56

It won't conflict because list types merge. They will just merge with one another.
