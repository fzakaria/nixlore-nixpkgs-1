From: "eflanagan0" <eflanagan0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modsecurity_standalone: rules-updater.pl is broken
Date: Mon, 22 Apr 2024 16:04:32 +0000
Message-ID: <301053.c2070037851@nixpkgs.nixlore.dev>
In-Reply-To: <301053@nixpkgs.nixlore.dev>
References: <301053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301053#issuecomment-2070037851
X-GitHub-Login: eflanagan0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens because of a missing Perl dependency.
A solution might entail adding LWP like other derivations do.
See: https://github.com/NixOS/nixpkgs/blob/ab3fc0538d2012d5da74fb6a28c78f2c37831998/pkgs/by-name/sl/slimserver/package.nix#L34
