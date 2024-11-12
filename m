From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mar1d: fix build
Date: Tue, 12 Nov 2024 16:20:30 +0000
Message-ID: <355125.c2470971785@nixpkgs.nixlore.dev>
In-Reply-To: <355125@nixpkgs.nixlore.dev>
References: <355125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355125#issuecomment-2470971785
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nitpick: I'd suggest applying nixfmt for each commit, as line 15 of `pkgs/by-name/ma/mar1d/package.nix` in this PR appears to be non-compliant ; same goes for #355115:

https://github.com/NixOS/nixpkgs/blob/403a63403242ee2ab497fc1f80fbcf5b380ac4a4/pkgs/by-name/be/benthos/package.nix#L25-L29
