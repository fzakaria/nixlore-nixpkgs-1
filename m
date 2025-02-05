From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInLinuxVM: fix simple build
Date: Wed, 05 Feb 2025 13:18:54 +0000
Message-ID: <378580.c2636835762@nixpkgs.nixlore.dev>
In-Reply-To: <378580@nixpkgs.nixlore.dev>
References: <378580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378580#issuecomment-2636835762
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They multi-variant can be tested with nix-build nixos/release.nix -A amazonImageZfs. This must have been broken for longer, I'm unclear why, because it is part of release.nix? Doesn't that mean it should not be broken? Edit: Also see #378799, which is equally odd that it was unnoticed.

IIRC AMIs get built in another repository these days: https://github.com/nixos/amis

Now idea how this interacts with nixpkgs though.
cc @arianvp any opinions on the amazon images still being in release.nix?
