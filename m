From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collect and add to PATH runtimeinputs of neovim plugin dependencies
Date: Sun, 03 Nov 2024 20:19:33 +0000
Message-ID: <352738.c2453564566@nixpkgs.nixlore.dev>
In-Reply-To: <352738@nixpkgs.nixlore.dev>
References: <352738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352738#issuecomment-2453564566
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing this only applies to runtime dependencies like C libraries that are called via FFI? For things like language servers, I wouldn't want a Neovim plugin resulting in those being pulled and added to the PATH. I typically add them to devShells.
