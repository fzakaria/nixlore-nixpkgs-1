From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja_1_11: init at 1.11.1
Date: Mon, 11 Nov 2024 20:27:41 +0000
Message-ID: <354367.c2468968137@nixpkgs.nixlore.dev>
In-Reply-To: <354367@nixpkgs.nixlore.dev>
References: <354367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354367#issuecomment-2468968137
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect `nix-prefetch` overrides `fetchFromGitHub` in a way that doesn't expose `rev` on the result, breaking the interface. That’s a `nix-prefetch` bug that should probably be fixed, although it would be possible to work around it in this package with a little contortion (to keep supporting `nix-update`, which is fussy in its own way).
