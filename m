From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Caido
Date: Tue, 24 Sep 2024 19:51:49 +0000
Message-ID: <267005.c2372243646@nixpkgs.nixlore.dev>
In-Reply-To: <267005@nixpkgs.nixlore.dev>
References: <267005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267005#issuecomment-2372243646
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is marked as "x64_64-linux"-only here:

https://github.com/NixOS/nixpkgs/blob/ac35e3b0e0d81c433012534bc213d4cf44da4fd7/pkgs/by-name/ca/caido/package.nix#L73

You can try building it on aarch64-darwin and if it works (or you can fix it), extend the `platforms` argument there.
