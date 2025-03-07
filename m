From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {easytier,lightningcss,minijinja,proto,qir-runner,tooling-language-server}: fix aarch64-linux build
Date: Fri, 07 Mar 2025 14:47:52 +0000
Message-ID: <387733.c2706635642@nixpkgs.nixlore.dev>
In-Reply-To: <387733@nixpkgs.nixlore.dev>
References: <387733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387733#issuecomment-2706635642
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @emilazy for clearing up that all of these will be fixed by https://github.com/NixOS/nixpkgs/pull/386191 which re-enables the [linker env vars](https://github.com/NixOS/nixpkgs/blob/bee08b3640c13c9fa3e9e50cbc2416ae2837dbb6/pkgs/build-support/rust/lib/default.nix#L56) that take precedence over any project-local cargo config.
