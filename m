From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: bruno-cli
Date: Tue, 05 Nov 2024 20:46:12 +0000
Message-ID: <335270.c2458120947@nixpkgs.nixlore.dev>
In-Reply-To: <335270@nixpkgs.nixlore.dev>
References: <335270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335270#issuecomment-2458120947
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing [bruno package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/br/bruno/package.nix) includes only the graphical application. There is also a CLI interface that is available from the same source.

The current build process does create the bru executable at node_packages/.bin/bru, but it only includes a reference to the source folder calling its run command. I tried to create a PR to package the CLI executable in a separate output, but I could not figure out how to get an executable version that wasn't just a symlink back to the original file.
