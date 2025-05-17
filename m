From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing-tray: drop
Date: Sat, 17 May 2025 14:31:14 +0000
Message-ID: <407970.r2848299407@nixpkgs.nixlore.dev>
In-Reply-To: <407970@nixpkgs.nixlore.dev>
References: <407970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407970#pullrequestreview-2848299407
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It's indeed broken, so let's drop it.

Would you mind adding an entry in `pkgs/top-level/aliases.nix` though? Perhaps you could even mention `syncthingtray` as an alternative. (we also package it and it's maintained)

Reviewed-by: patka-123 <patka-123@users.noreply.github.com>
