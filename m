From: "thilobillerbeck" <thilobillerbeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] README.md: fix NixOS logo
Date: Fri, 23 May 2025 21:44:29 +0000
Message-ID: <410312.c2905880511@nixpkgs.nixlore.dev>
In-Reply-To: <410312@nixpkgs.nixlore.dev>
References: <410312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410312#issuecomment-2905880511
X-GitHub-Login: thilobillerbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > For reference, the logo was still there 5 days ago: [web.archive.org/web/20250518194222/https://nixos.org/logo/nixos-hires.png](https://web.archive.org/web/20250518194222/https://nixos.org/logo/nixos-hires.png)
> 
> Seems like it was removed in [NixOS/nixos-homepage@d23ff62](https://github.com/NixOS/nixos-homepage/commit/d23ff62c7dd5e76f2bdace04ad532ea2d9dabd08) ([NixOS/nixos-homepage#1758](https://github.com/NixOS/nixos-homepage/pull/1758)).

I had no clue this cross-depended on the NixOS homepage... (since this was done before I got involved). Unfortunately, we have no quick way to find out what depends on us. This is why it'd be better to just have a single source of truth for our artworks.

For context, we replaced the artwork with refined versions with a consistent naming scheme. Unfortunately, that breaks everything that does not depend on the artwork repo... :(
