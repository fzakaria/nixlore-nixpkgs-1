From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordic: remove broken sddm "propagation"
Date: Sun, 25 May 2025 21:29:53 +0000
Message-ID: <410922.c2908093418@nixpkgs.nixlore.dev>
In-Reply-To: <410922@nixpkgs.nixlore.dev>
References: <410922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410922#issuecomment-2908093418
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so adding a theme to sddm extraPackages *will* respect propagatedBuildInputs, no need for user env hacks.
See also https://github.com/NixOS/nixpkgs/blob/063f43f2dbdef86376cc29ad646c45c46e93234c/pkgs/applications/display-managers/sddm/default.nix#L17-L21

Doesn't fix these all referencing qt5 though, we don't want that.
