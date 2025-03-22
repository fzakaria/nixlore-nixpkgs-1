From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: obs-aitum-multistream
Date: Sat, 22 Mar 2025 11:03:45 +0000
Message-ID: <391019.c2745212823@nixpkgs.nixlore.dev>
In-Reply-To: <391019@nixpkgs.nixlore.dev>
References: <391019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391019#issuecomment-2745212823
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as far as i can tell, obs-aitum can't be built with nix at the moment because the package still has massive flaws. Have you tried whether obs can load this package as a plugin? I know this from other applications as well, that plugins that have not yet been built with nix can still be loaded as plugins.
