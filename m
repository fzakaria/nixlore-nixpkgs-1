From: "brandishcode" <brandishcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: use unstable version instead of 1.9.4 (broken build)
Date: Thu, 29 May 2025 14:42:57 +0000
Message-ID: <410796.c2919625107@nixpkgs.nixlore.dev>
In-Reply-To: <410796@nixpkgs.nixlore.dev>
References: <410796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410796#issuecomment-2919625107
X-GitHub-Login: brandishcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@axelkar 

I actually found this `unstableGitUpdater`. Used here: https://github.com/NixOS/nixpkgs/blob/6b312e2cca63e8577795dacfb7d474dba8c4c70c/pkgs/by-name/nn/nn/package.nix#L20

Some documentation: https://wiki.nixos.org/w/index.php?title=Nixpkgs/Update_Scripts&mobileaction=toggle_view_desktop

I think this should be enough?
