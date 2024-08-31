From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5: missing candidate preview popup in non-posix shells
Date: Sat, 31 Aug 2024 13:05:51 +0000
Message-ID: <337249.c2322891994@nixpkgs.nixlore.dev>
In-Reply-To: <337249@nixpkgs.nixlore.dev>
References: <337249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337249#issuecomment-2322891994
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fcitx5 module sets it here:

https://github.com/NixOS/nixpkgs/blob/8863a9ab2ac6870d569af0cd0be72767ed940ff7/nixos/modules/i18n/input-method/fcitx5.nix#L139

So if your shell doesn't recognise `environment.variables` that sounds like you'd need to look there.
Though I'd say nushell is pretty inappropriate for a login shell IMO, especially in light of https://github.com/nushell/nushell/issues/10316, https://github.com/nushell/nushell/issues/7941, etc
