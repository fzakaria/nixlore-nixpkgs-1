From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.46.1 -> 0.46.2; hyprland-qtutils: init at 0.1.1
Date: Mon, 23 Dec 2024 00:31:46 +0000
Message-ID: <367113.c2558685149@nixpkgs.nixlore.dev>
In-Reply-To: <367113@nixpkgs.nixlore.dev>
References: <367113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367113#issuecomment-2558685149
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kolaente In the hyprland flake hyprland-qtutils are added not to buildInputs or runtimeInputs but directly to path in postInstall
https://github.com/hyprwm/Hyprland/blob/main/nix/default.nix#L174

here is the same line in the current nixpkg
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/hy/hyprland/package.nix#L199

@fufexan I don't really understand what is the difference between runtimeInputs and adding things to path with a wrapper like in examples above. Is it better to do it the way hyprland flake does?
