From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: on darwin, move app bundle into Applications folder and add wrapper at bin/ut1999 so `nix run` can start the app
Date: Sun, 09 Feb 2025 21:34:19 +0000
Message-ID: <380727.c2646610803@nixpkgs.nixlore.dev>
In-Reply-To: <380727@nixpkgs.nixlore.dev>
References: <380727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380727#issuecomment-2646610803
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have noticed that I cannot start the binary with `nix run .#ut1999`, while the same does work for `nix run nixpkgs#alacritty`, so there is likely something else missing still. I would appreciate some pointer, as I can't seem to find the relevant documentation yet.
