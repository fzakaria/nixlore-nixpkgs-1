From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-ld: add `cfg.package` to `environment.systemPackages`
Date: Thu, 23 May 2024 12:01:12 +0000
Message-ID: <313859.c2126935512@nixpkgs.nixlore.dev>
In-Reply-To: <313859@nixpkgs.nixlore.dev>
References: <313859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313859#issuecomment-2126935512
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why exactly? `nix-ld` isn't meant to be run directly, hence it's in `$out/libexec`, and this PR wouldn't put `nix-ld` on `PATH`
