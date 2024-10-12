From: "Ch4s3r" <Ch4s3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages do not work (cannot be installed/used/unpacked) on MacOS 15 Sequoia
Date: Sat, 12 Oct 2024 11:20:57 +0000
Message-ID: <347868.c2408527941@nixpkgs.nixlore.dev>
In-Reply-To: <347868@nixpkgs.nixlore.dev>
References: <347868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347868#issuecomment-2408527941
X-GitHub-Login: Ch4s3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not reproducible, as for me `slack` works, but for example `iterm2` fails with the same error but in another method, but also when creating a directory in `/nix/store/.../Applications/<app>`.
```
filesystem error: in create_directory: Operation not permitted ["/nix/store/81y294rm8s9ffnz5d9x98blxl9m61gh4-iterm2-3.5.4/Applications/iTerm2.app"]
error: some substitutes for the outputs of derivation '/nix/store/mvp8x0a151ri3cgh401x32jz4arqska1-iterm2-3.5.4.drv' failed (usually happens due to networking issues); try '--fallback' to build derivation from source
error: 1 dependencies of derivation '/nix/store/dvz39vznr5zbgssqyyfkn5k5lgxlz22z-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5z24d7fribxr2926yvyfy46iyndbyxky-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1dxravhkjfghy75vwh74qqgys2w5fzaf-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/07wil09if63r9p5f2v471aig726lz81s-home-manager-generation.drv' failed to build
```
