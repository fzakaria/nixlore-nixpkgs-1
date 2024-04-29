From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winePackages.{stable,unstable,staging}: cleanups
Date: Mon, 29 Apr 2024 15:12:13 +0000
Message-ID: <307450.c2083005436@nixpkgs.nixlore.dev>
In-Reply-To: <307450@nixpkgs.nixlore.dev>
References: <307450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307450#issuecomment-2083005436
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then I don't understand what happens (possibly it's my failure to see some effect — or a preexisting problem). The patch is mentioned once, in `sources.nix`, only for «stable», and I found no logic that would apply it to «unstable». What am I missing?

Unstable inherits the patches from stable.

https://github.com/NixOS/nixpkgs/blob/5038fa2ce11a8306a25cc9e98df36c6ae5776285/pkgs/applications/emulators/wine/sources.nix#L70-L75
