From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Itsycal package could not run when installed by Nix
Date: Mon, 26 Jan 2026 17:33:35 +0000
Message-ID: <377645.c3800802129@nixpkgs.nixlore.dev>
In-Reply-To: <377645@nixpkgs.nixlore.dev>
References: <377645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377645#issuecomment-3800802129
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use nix-darwin, which installs apps to `/Applications/Nix Apps`.

https://github.com/nix-darwin/nix-darwin/blob/0fc4e7ac670a0ed874abacf73c4b072a6a58064b/modules/system/applications.nix#L85
