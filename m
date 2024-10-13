From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-upgrade.service and nixos-rebuild-switch-configuration.service (system.autoUpgrade) hang and do not exit
Date: Sun, 13 Oct 2024 19:40:28 +0000
Message-ID: <347315.c2409099867@nixpkgs.nixlore.dev>
In-Reply-To: <347315@nixpkgs.nixlore.dev>
References: <347315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347315#issuecomment-2409099867
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have my own service that checks git commit sign and then runs nixos-rebuild switch. It started hanging, too. So it just hangs on a clean nixos-rebuild call w/o hardening or whatever. Module can be found [here](https://git.voronind.com/voronind/nix/src/branch/main/module/AutoUpdateSigned.nix).
