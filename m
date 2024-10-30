From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: fix macOS sandbox escape via builtin builders
Date: Wed, 30 Oct 2024 20:50:26 +0000
Message-ID: <352455.c2448351213@nixpkgs.nixlore.dev>
In-Reply-To: <352455@nixpkgs.nixlore.dev>
References: <352455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352455#issuecomment-2448351213
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m confused – the fallback paths just contain Nix store paths that are present in `cache.nixos.org`, right? We can set them to the resulting derivation hashes here (and then set them again when there is a proper release).

Edit: Ah, saw your edit. Okay, let’s just merge this then.
