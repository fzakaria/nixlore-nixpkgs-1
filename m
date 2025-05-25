From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordic: remove broken sddm "propagation"
Date: Sun, 25 May 2025 21:15:56 +0000
Message-ID: <410922.c2908086628@nixpkgs.nixlore.dev>
In-Reply-To: <410922@nixpkgs.nixlore.dev>
References: <410922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410922#issuecomment-2908086628
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, seems catppuccin does something similar:
https://github.com/NixOS/nixpkgs/blob/063f43f2dbdef86376cc29ad646c45c46e93234c/pkgs/by-name/ca/catppuccin-sddm/package.nix#L70

And so does layan, though in a less hacky way:
https://github.com/NixOS/nixpkgs/blob/063f43f2dbdef86376cc29ad646c45c46e93234c/pkgs/data/themes/layan-kde/default.nix#L22-L28
