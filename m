From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosConfigurations with `environment.noXlibs` can't be built with `nixos-rebuild build-vm`
Date: Tue, 16 Apr 2024 20:43:52 +0000
Message-ID: <265675.c2059893150@nixpkgs.nixlore.dev>
In-Reply-To: <265675@nixpkgs.nixlore.dev>
References: <265675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265675#issuecomment-2059893150
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the mentioned pipewire build issue should be fixed since https://github.com/NixOS/nixpkgs/pull/258812 which is disabling ffadoSupport when x11Support is disabled (which is set by no-x-lib.)
