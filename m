From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexText: does not work with Inkscape
Date: Sat, 27 Apr 2024 16:31:00 +0000
Message-ID: <270509.c2081030218@nixpkgs.nixlore.dev>
In-Reply-To: <270509@nixpkgs.nixlore.dev>
References: <270509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270509#issuecomment-2081030218
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry to revive this thread, it doesn't work for me. the `launch.sh` script errors out i believe because it doesn't contain the path to `inkex` package.

I'm afraid we'd need a bit more information. I just tested on latest nixos-unstable (7bb2ccd8cdc44c91edba16c48d2c8f331fb3d856) using the shell.nix above and it worked for me.

Are you using inkscape on NixOS or on a different platform? Are you using the shell.nix from above or some other way to create the inkscape? Exactly when do you get an error, and what does the error look like?
