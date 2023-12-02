From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: bob (neovim)
Date: Sat, 02 Dec 2023 13:38:08 +0000
Message-ID: <271480.c1837151004@nixpkgs.nixlore.dev>
In-Reply-To: <271480@nixpkgs.nixlore.dev>
References: <271480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271480#issuecomment-1837151004
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arf seems like the updated flake is broken for development:
```
note: keeping build directory '/tmp/nix-build-luajit2.1-nvim-client-0.2.4-1.drv-0'
error: builder for '/nix/store/rdacd24iam4pwgh0sd39sgdqs5j5ghac-luajit2.1-nvim-client-0.2.4-1.drv' failed with exit code 1;
       last 20 log lines:
       > structuredAttrs is enabled
       > unpacking sources
       > unpacking source archive /nix/store/z1md67b6550bdpxqnkk7z75s92balpc3-0.2.4-1.tar.gz
       > source root is lua-client-0.2.4-1
       > setting SOURCE_DATE_EPOCH to timestamp 1655107222 of file lua-client-0.2.4-1/test/stdio_fixture.lua
       > patching sources
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > building
       > installing
       > Missing dependencies for nvim-client 0.2.4-1:
       >    mpack (not installed)
       >
       > nvim-client 0.2.4-1 depends on lua >= 5.1 (5.1-1 provided by VM)
       > nvim-client 0.2.4-1 depends on mpack (not installed)
       > Warning: Failed searching manifest: Failed downloading https://luarocks.org/manifest-5.1 - no downloader tool available, please install wget or curl in your system
       > Warning: Failed searching manifest: Failed downloading https://raw.githubusercontent.com/rocks-moonscript-org/moonrocks-mirror/master/manifest-5.1 - no downloader tool available, please install wget or curl in your system
       > Warning: Failed searching manifest: Failed downloading https://luafr.org/luarocks/manifest-5.1 - no downloader tool available, please install wget or curl in your system
       >
       > Error: Could not satisfy dependency mpack: No results matching query were found for Lua 5.1.
```
