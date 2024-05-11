From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-sddm: init at 1.0.0
Date: Sat, 11 May 2024 06:27:00 +0000
Message-ID: <296682.c2105592244@nixpkgs.nixlore.dev>
In-Reply-To: <296682@nixpkgs.nixlore.dev>
References: <296682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296682#issuecomment-2105592244
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @pluiedev I'm sorry, I checked the RFC but didn't understand what I'm supposed to do ? Could you point me in a direction ? Thanks !
> 
> Move `pkgs/data/themes/catppuccin-sddm/default.nix` to `pkgs/by-name/ca/catppuccin-sddm/package.nix`, and remove the addition to `pkgs/top-level/all-packages.nix`

Sorry for the delay, made the changes, rebased on more recent master.
