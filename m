From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: allow to select xdg-desktop-portal packages
Date: Fri, 02 May 2025 08:23:19 +0000
Message-ID: <403064.c2846646283@nixpkgs.nixlore.dev>
In-Reply-To: <403064@nixpkgs.nixlore.dev>
References: <403064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403064#issuecomment-2846646283
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron I would suggest that we make a derivation that's easy to override, and NixOS (or Home Manager) modules can build on top of it, but I wouldn't make it mandatory to use NixOS modules to have the desired derivation.

I wouldn't want to rebuild my operating system just to install `zoom`. Home Manager is better suited to manage user applications for most folks, wouldn't want to impose a NixOS module. In any case, a HM module would make more sense.
