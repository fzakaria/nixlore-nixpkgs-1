From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gerbil 0.18 cannot produce working executables on macOS
Date: Mon, 11 Dec 2023 03:13:22 +0000
Message-ID: <272967.c1849257740@nixpkgs.nixlore.dev>
In-Reply-To: <272967@nixpkgs.nixlore.dev>
References: <272967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272967#issuecomment-1849257740
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A variant of your `flake.nix` works for me, building executables without this `tmp/nix-build` nonsense. Are you sure your environment is clean? You shouldn't be exporting any `GERBIL_HOME`, `GERBIL_PREFIX`, `GERBIL_BUILD_PREFIX` or such variables.
