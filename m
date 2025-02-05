From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow specifying specialArgs from nixos-rebuild?
Date: Wed, 05 Feb 2025 16:21:59 +0000
Message-ID: <323717.c2637405037@nixpkgs.nixlore.dev>
In-Reply-To: <323717@nixpkgs.nixlore.dev>
References: <323717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323717#issuecomment-2637405037
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They don't seem any less "reproducible" than using `-I` / `NIX_PATH` to specify different `nixpkgs` or `nixos-config` or any other search path entries, or `--override-input`, or `builtins.getEnv`,

Those reliances on environment variables were a massive mistake (possibly nix's biggest design mistake out of the ones that still exist), and flakes are meant to address that source of impurity by ignoring envvars entirely.
