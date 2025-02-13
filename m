From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gallery-dl: fix `checkPhase` on case-insensitive filesystems
Date: Thu, 13 Feb 2025 05:15:03 +0000
Message-ID: <380774.c2655499216@nixpkgs.nixlore.dev>
In-Reply-To: <380774@nixpkgs.nixlore.dev>
References: <380774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380774#issuecomment-2655499216
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's specific to macOS (which typically uses a case-insensitive filesystem for the Nix store): https://nix.dev/manual/nix/2.24/command-ref/conf-file.html?highlight=use-case-hack#conf-use-case-hack
