From: "haykodarb" <haykodarb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-arm-embedded-13: Python in gdb is broken, `import subprocess` fails
Date: Thu, 05 Sep 2024 16:13:36 +0000
Message-ID: <303651.c2332139496@nixpkgs.nixlore.dev>
In-Reply-To: <303651@nixpkgs.nixlore.dev>
References: <303651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303651#issuecomment-2332139496
X-GitHub-Login: haykodarb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Immediate solution for me was just to have gdb installed as a package and for building the project run `nix-shell -p gcc-arm-embedded` in a different terminal to the one used for GDB and then run make to compile the project.
