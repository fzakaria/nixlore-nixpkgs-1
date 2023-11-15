From: "teldra" <teldra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gonic: podcast-path is readonly
Date: Wed, 15 Nov 2023 14:33:43 +0000
Message-ID: <267677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267677
X-GitHub-Login: teldra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
I suspect that 'podcast-path' should not be 'BindReadOnlyPaths.'.  
My installation complains that this location is read-only, when adding feeds.

https://github.com/NixOS/nixpkgs/blob/d4b5a67bbe9ef750bd2fdffd4cad400dd5553af8/nixos/modules/services/audio/gonic.nix#L62C30-L62C30

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267677
