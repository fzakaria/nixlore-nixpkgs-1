From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] everforest-gtk-theme: init at 0-unstable-2023-03-20
Date: Wed, 26 Jun 2024 18:37:36 +0000
Message-ID: <313761.rc1655358412@nixpkgs.nixlore.dev>
In-Reply-To: <313761.rc1613087771@nixpkgs.nixlore.dev>
References: <313761@nixpkgs.nixlore.dev> <313761.rc1613087771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313761#discussion_r1655358412
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/everforest-gtk-theme/default.nix b/pkgs/data/themes/everforest-gtk-theme/default.nix

It makes it so you don't need to add the package to `all-packages.nix`, AFAIK it's the new convention and should be used for new packages. See: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
