From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: remove Exec=<absolute path> in desktop entries
Date: Thu, 02 May 2024 07:44:30 +0000
Message-ID: <308324.c2089821515@nixpkgs.nixlore.dev>
In-Reply-To: <308324@nixpkgs.nixlore.dev>
References: <308324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308324#issuecomment-2089821515
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen a seemingly valid reason to use store path:

https://github.com/NixOS/nixpkgs/blob/58a1abdbae3217ca6b702f03d3b35125d88a2994/pkgs/applications/misc/redshift/default.nix#L80-L92

Unfortunately, the user who wrote this seems no longer active on GitHub.

Now we have a problem. God knows why those packages that specifically replace `Exec=foo` with `Exec=$out/bin/foo` do this (most even without a comment) ? ?
