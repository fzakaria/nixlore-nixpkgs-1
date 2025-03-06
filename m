From: "podocarp" <podocarp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openscad-unstable on darwin
Date: Thu, 06 Mar 2025 06:10:21 +0000
Message-ID: <387488.c2702904549@nixpkgs.nixlore.dev>
In-Reply-To: <387488@nixpkgs.nixlore.dev>
References: <387488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387488#issuecomment-2702904549
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works after disabling tests. Now I'm trying to fix the postInstall hook... I'm trying to copy over functionality from the regular package https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/graphics/openscad/default.nix#L151
