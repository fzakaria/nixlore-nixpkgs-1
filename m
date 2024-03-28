From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grimblast: respect `programs.hyprland.xwayland.enable = false;`
Date: Thu, 28 Mar 2024 07:03:10 +0000
Message-ID: <299658.c2024536950@nixpkgs.nixlore.dev>
In-Reply-To: <299658@nixpkgs.nixlore.dev>
References: <299658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299658#issuecomment-2024536950
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages cannot respect nixos modules. I don't know if adding `nixpkgs.overlays` to the nixos module is a better way to handle it, but it's probably not. The better way is adding an overlay yourself.
