From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot_4: fails to run in non-NixOS system likely due to missing OpenGL runtime dependency
Date: Thu, 22 Aug 2024 12:05:13 +0000
Message-ID: <336400.c2304502660@nixpkgs.nixlore.dev>
In-Reply-To: <336400@nixpkgs.nixlore.dev>
References: <336400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336400#issuecomment-2304502660
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are many approaches to integrating it with home-manager: https://github.com/nix-community/home-manager/issues/3968. Even though they don't operate the way you described, it might help you.

You could try playing with `home.sessionVariables` for home-manager and https://github.com/nix-community/nix-direnv with https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs-mkShell (or devenv.sh) to automate injecting it on shells, but I guess it might break the host's apps.
