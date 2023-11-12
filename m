From: "io12" <io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flatpak: pass system icons and fonts
Date: Sun, 12 Nov 2023 19:55:48 +0000
Message-ID: <262462.c1807223190@nixpkgs.nixlore.dev>
In-Reply-To: <262462@nixpkgs.nixlore.dev>
References: <262462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262462#issuecomment-1807223190
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! I applied the suggestions.

> This will not handle symlinks pointing to trees of symlinks (e.g. when using font collections produced with buildEnv) but I am not sure how common that is.

I think it does, because `get_nix_closure()` is recursive. I think I remember this being a requirement for icons.
