From: "materusPL" <materusPL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SFML segfaults
Date: Wed, 25 Oct 2023 16:32:01 +0000
Message-ID: <262727.c1779649755@nixpkgs.nixlore.dev>
In-Reply-To: <262727@nixpkgs.nixlore.dev>
References: <262727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262727#issuecomment-1779649755
X-GitHub-Login: materusPL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works fine for me on NixOS unstable.
Have you tried adding `--pure` flag to nix-shell?
Also since you're on Arch , did you run it with [NixGL](https://nixos.wiki/wiki/Nixpkgs_with_OpenGL_on_non-NixOS)?
