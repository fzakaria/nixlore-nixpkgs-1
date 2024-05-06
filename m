From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dolphin (Plasma 6) cannot compress files using context menu
Date: Mon, 06 May 2024 21:14:49 +0000
Message-ID: <308540.c2096930895@nixpkgs.nixlore.dev>
In-Reply-To: <308540@nixpkgs.nixlore.dev>
References: <308540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308540#issuecomment-2096930895
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recognized that `kdePackages.ark` should be already listed as optional package in the module. see https://github.com/NixOS/nixpkgs/blob/39c6c3428f160e47beb7915d5a12ba301831692a/nixos/modules/services/desktop-managers/plasma6.nix#L158

So not adding any `ark` on your end should also work. Can you confirm that?
If it would not have been there, i would have recommended to add it as optional package there...
