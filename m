From: "svobot" <svobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire: Broken media playback
Date: Fri, 14 Mar 2025 13:22:32 +0000
Message-ID: <389803.c2724686913@nixpkgs.nixlore.dev>
In-Reply-To: <389803@nixpkgs.nixlore.dev>
References: <389803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389803#issuecomment-2724686913
X-GitHub-Login: svobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. You mean 6.13.7? BTW, how should I best go about using a package from `master` if it's not yet in `nixos-unstable`? I ended up adding a `nixpkgs-master.url = "github:NixOS/nixpkgs/master"` flake input and then changing `boot.kernelPackages` to `inputs.nixpkgs-master.legacyPackages.${pkgs.system}.linuxPackages_latest`.
