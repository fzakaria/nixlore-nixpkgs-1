From: "oenu" <oenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lldb_19
Date: Wed, 12 Feb 2025 16:06:45 +0000
Message-ID: <380196.c2654171465@nixpkgs.nixlore.dev>
In-Reply-To: <380196@nixpkgs.nixlore.dev>
References: <380196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380196#issuecomment-2654171465
X-GitHub-Login: oenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I am trying to do a `nixos-rebuild switch --flake . ` on my system after updating the flake and still have the error on noBrokenSymlinks
> > ```
> > error: builder for '/nix/store/ckiqwlvj1v4jkpzg7x2b6n3xb8q20ncz-lldb-19.1.7.drv' failed with exit code 1;
> >        last 25 log lines:
> >        > -- Installing: /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib/lib/../lib/python3.12/site-packages/lldb/__init__.py
> >        > -- Installing: /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib/lib/../lib/lua/5.3
> >        > -- Installing: /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib/lib/../lib/lua/5.3/lldb.so
> >        > Running phase: fixupPhase
> >        > shrinking RPATHs of ELF executables and libraries in /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7
> >        > shrinking /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7/bin/lldb-dap
> >        > shrinking /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7/bin/.lldb-wrapped
> >        > shrinking /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7/bin/lldb-argdumper
> >        > shrinking /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7/bin/lldb-instr
> >        > shrinking /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7/bin/lldb-server
> >        > checking for references to /build/ in /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7...
> >        > patching script interpreter paths in /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7
> >        > stripping (with command strip and flags -S -p) in  /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7/bin
> >        > shrinking RPATHs of ELF executables and libraries in /nix/store/hqcrbfvw1463h6ay1261lwhr5hby5id2-lldb-19.1.7-dev
> >        > checking for references to /build/ in /nix/store/hqcrbfvw1463h6ay1261lwhr5hby5id2-lldb-19.1.7-dev...
> >        > patching script interpreter paths in /nix/store/hqcrbfvw1463h6ay1261lwhr5hby5id2-lldb-19.1.7-dev
> >        > shrinking RPATHs of ELF executables and libraries in /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib
> >        > shrinking /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib/lib/liblldbIntelFeatures.so.19.1
> >        > shrinking /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib/lib/liblldb.so.19.1.7
> >        > checking for references to /build/ in /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib...
> >        > patching script interpreter paths in /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib
> >        > stripping (with command strip and flags -S -p) in  /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib/lib
> >        > rewriting symlink /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7/share/vscode/extensions/llvm-org.lldb-dap-0.2.0/bin/lldb-dap to be relative to /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7
> >        > ERROR: noBrokenSymlinks: the symlink /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib/lib/python3.12/site-packages/lldb/lldb-argdumper points to a missing target /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib/bin/lldb-argdumper
> >        > ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > Anything I need to do to fix, or should it have "self-healed".
> 
> please, wait for the fix pr merged into nixos-unstable.

Genuine question, is there a non obvious place that tracks commits moving through the process of being merged or is it just wait for it to be present in the git logs?
