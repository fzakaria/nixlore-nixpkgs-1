From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta.mainProgram set to nonexisting executable for some packages
Date: Fri, 21 Jun 2024 20:20:38 +0000
Message-ID: <298509.c2183399671@nixpkgs.nixlore.dev>
In-Reply-To: <298509@nixpkgs.nixlore.dev>
References: <298509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298509#issuecomment-2183399671
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have `caddy-latest` package.

And `caddy` has everything it needs: https://github.com/NixOS/nixpkgs/blob/f5afb674ec28f3647113ed7918adf8618de381df/pkgs/by-name/ca/caddy/package.nix#L76

Result: your `nixpkgs` is out of date, I guess.
