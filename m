From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: bump required Bash version from 4 to 5
Date: Tue, 10 Sep 2024 02:38:27 +0000
Message-ID: <340765.c2339494493@nixpkgs.nixlore.dev>
In-Reply-To: <340765@nixpkgs.nixlore.dev>
References: <340765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340765#issuecomment-2339494493
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Honestly it’s unclear to me why we even support Bash versions other than the one in Nixpkgs.

IIRC `nix-shell` uses Bash from the user environment (i.e. `PATH`) in some cases. I don’t think that’s the case for `nix develop` though.

See also https://nix.dev/manual/nix/2.23/command-ref/nix-shell.html#environment-variables:~:text=Defaults%20to%20the%20bash,PATH%20if%20not%20found%2E
