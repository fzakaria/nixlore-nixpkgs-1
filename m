From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope 3.14.23 broken
Date: Fri, 12 Jul 2024 21:22:27 +0000
Message-ID: <326591.c2226371709@nixpkgs.nixlore.dev>
In-Reply-To: <326591@nixpkgs.nixlore.dev>
References: <326591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326591#issuecomment-2226371709
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is with the module -- looks like it doesn't actually add the gamescope package into `environment.systemPackages`, but instead a wrapper.
https://github.com/NixOS/nixpkgs/blob/a046c1202e11b62cbede5385ba64908feb7bfac4/nixos/modules/programs/gamescope.nix#L18
