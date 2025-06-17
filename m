From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sioyek: no window on wayland
Date: Tue, 17 Jun 2025 00:32:16 +0000
Message-ID: <417301.c2978556361@nixpkgs.nixlore.dev>
In-Reply-To: <417301@nixpkgs.nixlore.dev>
References: <417301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417301#issuecomment-2978556361
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm yeah, I can run the version in `nixos-25.05` on wayland just fine, no issues on my end. For reference my environment variables are as follows:
> 
> ```
> QT_STYLE_OVERRIDE=adwaita-dark
> QT_QPA_PLATFORMTHEME=adwaita
> XDG_SESSION_TYPE=wayland
> ```
> 
> You can try running a more recent version with
> 
> ```
> nix run github:nixos/nixpkgs/nixpkgs-unstable#sioyek
> ```
> 
> and if that works it can be back-ported to the previous release.

It doesn't work either.
