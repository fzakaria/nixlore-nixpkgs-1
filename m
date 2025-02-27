From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veridian: init at 0-unstable-2024-12-25
Date: Thu, 27 Feb 2025 11:38:49 +0000
Message-ID: <382957.c2687699972@nixpkgs.nixlore.dev>
In-Reply-To: <382957@nixpkgs.nixlore.dev>
References: <382957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382957#issuecomment-2687699972
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you tell me what command you're using to build your package? Seems like you're using `nix-shell`
It looks like you're using an older nixpkgs for building (probably some 24.11 rev).
I think you're supposed to do `nix-build -A veridian` or `nix build .#veridian`.
Or if you really want to use `nix-shell` then `nix-shell -I nixpkgs=./. -p veridian`.
