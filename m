From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-gtk-theme: 0-unstable-2024-06-27 -> 0-unstable-2024-07-22
Date: Fri, 16 Aug 2024 11:18:07 +0000
Message-ID: <326678.c2293319892@nixpkgs.nixlore.dev>
In-Reply-To: <326678@nixpkgs.nixlore.dev>
References: <326678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326678#issuecomment-2293319892
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to be rebased due to a merge conflict by https://github.com/NixOS/nixpkgs/commit/2638e899c07ebe8e41dea7960e2704d3419d0cc1
I re-tested it in a VM and when using 
```nix
environment.systemPackages = with pkgs; [
  (gruvbox-gtk-theme.override { themeVariants = [ "all" ]; })
 themechanger
];
```
I see all the variants and can choose from them with `themechanger`.
Since this seems to be an upstream decision and the rest of this PR looks good, I'm fine with merging this after the rebase.
