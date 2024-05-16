From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webcord-vencord: Hang and segmentation fault on startup.
Date: Thu, 16 May 2024 14:37:15 +0000
Message-ID: <312208.c2115429762@nixpkgs.nixlore.dev>
In-Reply-To: <312208@nixpkgs.nixlore.dev>
References: <312208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312208#issuecomment-2115429762
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've never run into such an issue on sway. @YaroKasear did you ensure to disable hyprland when testing sway? Also, can you try with `(pkgs.webcord-vencord.override { electron = pkgs.electron_29; })` to rule out any electron issues?
